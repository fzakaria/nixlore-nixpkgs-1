From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Sun, 25 May 2025 18:32:19 +0000
Message-ID: <407910.c2907993208@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#issuecomment-2907993208
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407910`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/15239961501

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- c3d

  :x: 33 packages failed to build:

- ants
- elmerfem
- f3d
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- pcl
- python312Packages.f3d
- python312Packages.gdcm
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python313Packages.f3d
- python313Packages.gdcm
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.openusd
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- therion
- vtk (vtk_9)
- vtkWithQt5 (vtk_9_withQt5)
- vtkWithQt6 (vtk_9_withQt6)

  :white_check_mark: 6 packages built:

- openusd
- python312Packages.openusd
- python312Packages.wslink
- python312Packages.wslink.dist
- python313Packages.wslink
- python313Packages.wslink.dist

---

Error logs: `aarch64-darwin`

python312Packages.vtk
<pre>/nix/store/rfng4494hxqxjgsamkcd01mzfdp2fwlh-libcxx-19.1.7-dev/include/c++/v1/strstream:233:7: note: 'istrstream' has been explicitly marked deprecated here
  233 | class _LIBCPP_DEPRECATED _LIBCPP_EXPORTED_FROM_ABI istrstream : public istream {
      |       ^
/nix/store/rfng4494hxqxjgsamkcd01mzfdp2fwlh-libcxx-19.1.7-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
In file included from /tmp/nix-build-vtk-9.4.2.drv-0/VTK-9.4.2/ThirdParty/xdmf2/vtkxdmf2/libsrc/XdmfExprYacc.cxx:140:
In file included from /tmp/nix-build-vtk-9.4.2.drv-0/VTK-9.4.2/ThirdParty/xdmf2/vtkxdmf2/libsrc/XdmfArray.h:28:
In file included from /tmp/nix-build-vtk-9.4.2.drv-0/VTK-9.4.2/ThirdParty/xdmf2/vtkxdmf2/libsrc/XdmfDataDesc.h:28:
/tmp/nix-build-vtk-9.4.2.drv-0/VTK-9.4.2/ThirdParty/xdmf2/vtkxdmf2/libsrc/XdmfObject.h:517:20: warning: 'istrstream' is deprecated [-Wdeprecated-declarations]
  517 | extern XDMF_EXPORT istrstream& XDMF_READ_STREAM64(istrstream& istr, XDMF_64_INT& i);
      |                    ^
/nix/store/rfng4494hxqxjgsamkcd01mzfdp2fwlh-libcxx-19.1.7-dev/include/c++/v1/strstream:233:7: note: 'istrstream' has been explicitly marked deprecated here
  233 | class _LIBCPP_DEPRECATED _LIBCPP_EXPORTED_FROM_ABI istrstream : public istream {
      |       ^
/nix/store/rfng4494hxqxjgsamkcd01mzfdp2fwlh-libcxx-19.1.7-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
2 warnings generated.
[  1%] Building CXX object ThirdParty/xdmf3/vtkxdmf3/core/CMakeFiles/vtkxdmfcore.dir/XdmfArray.cpp.o</pre>

python313Packages.openusd
<pre>[2532/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/stageCache.cpp.o
[2533/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/sparseValueWriter.cpp.o
[2534/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/timeCodeRange.cpp.o
[2535/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/stitch.cpp.o
[2536/4314] Generating moduleDeps.cpp
[2537/4314] Generating moduleDeps.cpp
[2538/4314] Generating moduleDeps.cpp
[2539/4314] Generating moduleDeps.cpp
[2540/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/stitchClips.cpp.o
[2541/4314] Building CXX object pxr/usd/usdUtils/CMakeFiles/usdUtils.dir/usdzPackage.cpp.o
[2542/4314] Generating moduleDeps.cpp
[2543/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/moduleDeps.cpp.o
[2544/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/field3DAsset.cpp.o
[2545/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/fieldAsset.cpp.o
[2546/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/fieldBase.cpp.o
[2547/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/tokens.cpp.o
[2548/4314] Building CXX object pxr/usd/usdLux/CMakeFiles/usdLux.dir/moduleDeps.cpp.o
[2549/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/openVDBAsset.cpp.o
[2550/4314] Building CXX object pxr/usd/usdVol/CMakeFiles/usdVol.dir/volume.cpp.o
[2551/4314] Building CXX object pxr/usd/usdLux/CMakeFiles/usdLux.dir/blackbody.cpp.o</pre>
