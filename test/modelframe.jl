@testset "ModelFrame (legacy API)" begin

    @testset "Constant-only formula (#269)" begin
        data = (unused = [missing, 1, missing],)
        @test ModelMatrix(ModelFrame(@formula(0 ~ 1), data)).m == ones(3, 1)
        @test size(ModelMatrix(ModelFrame(@formula(0 ~ 0), data))) == (3, 0)
        for empty_data in ((unused = Int[],), NamedTuple())
            @test size(ModelMatrix(ModelFrame(@formula(0 ~ 1), empty_data))) == (0, 1)
        end
    end

    @testset "#133" begin
        df = (x = rand(12),
              y = categorical(repeat(1:3, inner=4)),
              z = categorical(repeat(1:2, outer=6)));
        f = @formula(x ~ y * z);
        mf = ModelFrame(f, df)
        mm = ModelMatrix(mf)
        @test mm.assign == [1, 2, 2, 3, 4, 4]
        
        # `q` isn't in df  - should throw ArgumentError
        f2 = @formula(x ~ y * q)
        @test_throws ArgumentError ModelFrame(f2, df)
        
    end
    
end
