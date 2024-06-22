From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Sat, 22 Jun 2024 09:05:59 +0000
Message-ID: <321685.c2183953843@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2183953843
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/9k9fgrjqx9s8v0ya65a08qa37l41m1im-bambu-studio-01.09.03.50.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/src/slic3r/GUI/SelectMachine.hpp:65: warning: 'int Slic3r::GUI::get_brightness_value(wxImage)' defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-function-Wunused-function8;;]
       >    65 | static int get_brightness_value(wxImage image) {
       >       |
       > In file included from /build/source/src/slic3r/GUI/WipeTowerDialog.hpp:4,
       >                  from /build/source/src/slic3r/GUI/WipeTowerDialog.cpp:4:
       > /build/source/src/slic3r/GUI/GUI_Utils.hpp:42: warning: 'std::array<float, 4> Slic3r::GUI::decode_color_to_float_array(std::string)' defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-function-Wunused-function8;;]
       >    42 | static std::array<float, 4> decode_color_to_float_array(const std::string color)
       >       |
       > make[1]: *** [CMakeFiles/Makefile2:1140: src/slic3r/CMakeFiles/libslic3r_gui.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/9k9fgrjqx9s8v0ya65a08qa37l41m1im-bambu-studio-01.09.03.50.drv'.
error: builder for '/nix/store/8zrf0gv9hmphys4pkrx8y1py1n1dxq90-orca-slicer-2.1.0.drv' failed with exit code 2;
       last 10 log lines:
       >     inlined from 'std::pair<unsigned int, unsigned int> priv::find_closest_point_pair(const Slic3r::ExPolygons&, const std::vector<bool>&, const Slic3r::ExPolygonsIndices&, const std::vector<bool>&)' at /build/source/src/libslic3r/CutSurface.cpp:2010:
       > /nix/store/qjl1wmjh7y8mkfy4kprg9dfpi2f283cf-eigen-3.4.0/include/eigen3/Eigen/src/Core/PlainObjectBase.h:512:17: warning: 'hit_point.Eigen::Matrix<double, 2, 1, 2, 2, 1>::<unnamed>.Eigen::PlainObjectBase<Eigen::Matrix<double, 2, 1, 2> >::m_storage' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
       >   512 |       : Base(), m_storage(other.m_storage) { }
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/libslic3r/CutSurface.cpp: In function 'std::pair<unsigned int, unsigned int> priv::find_closest_point_pair(const Slic3r::ExPolygons&, const std::vector<bool>&, const Slic3r::ExPolygonsIndices&, const std::vector<bool>&)':
       > /build/source/src/libslic3r/CutSurface.cpp:1996: note: 'hit_point' declared here
       >  1996 |                 Vec2d  hit_point;
       >       |
       > make[1]: *** [CMakeFiles/Makefile2:1087: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/8zrf0gv9hmphys4pkrx8y1py1n1dxq90-orca-slicer-2.1.0.drv'.
error: 2 dependencies of derivation '/nix/store/px5pip2ppfdlb0mxv6m1wbvm40nf1d76-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/321685

4 packages failed to build:
bambu-studio bambu-studio.debug orca-slicer orca-slicer.debug


```
