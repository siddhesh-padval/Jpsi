program main
    implicit none

    real(8) p1(0:3), p2(0:3), p3(0:3), p4(0:3), p5(0:3)
    real(8), parameter :: alphaS=0.118d0, eQ=2d0/3d0, mC=1.5d0

    real(8) m2, m2reg, mR

    p1 = (/ 10d0,  0d0,  0d0,  10d0 /)
    p2 = (/ 10d0,  0d0,  0d0, -10d0 /)
    p3 = (/  5d0,  3d0,  0d0,   2d0 /)
    p4 = (/  6d0, -2d0,  1d0,  -3d0 /)
    p5 = p1 + p2 - p3 - p4

    print *, "m2 = ", m2(alphaS,eQ,mC,p1,p2,p3,p4,p5)

    mR = 0d0
    print *, "m2reg = ", m2reg(mR,alphaS,eQ,mC,p1,p2,p3,p4,p5)

    mR = 2d0
    print *, "m2reg = ", m2reg(mR,alphaS,eQ,mC,p1,p2,p3,p4,p5)

end program main