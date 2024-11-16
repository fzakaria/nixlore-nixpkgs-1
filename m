From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 16 Nov 2024 22:09:57 +0000
Message-ID: <325630.rc1845249444@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.b4fadb970489@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.b4fadb970489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1845249444
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/itk_4_13/package.nix b/pkgs/by-name/ot/otb/itk_4_13/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    hdf5-cpp
> +    libjpeg
> +    libpng
> +    libtiff
> +    zlib
> +  ];
> +
> +  meta = {

set meta.platforms = linux or fix
```
In file included from /tmp/nix-build-itk-4.13.3.drv-0/source/Modules/ThirdParty/VNL/src/vxl/core/vnl/vnl_sparse_matrix_linear_system.cxx:6:
In file included from /tmp/nix-build-itk-4.13.3.drv-0/source/Modules/ThirdParty/VNL/src/vxl/core/vnl/vnl_sparse_matrix_linear_system.h:24:
/tmp/nix-build-itk-4.13.3.drv-0/source/Modules/ThirdParty/VNL/src/vxl/core/vnl/vnl_sparse_matrix.h:97:29: error: no template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?
  struct less : public std::binary_function<vnl_sparse_matrix_pair, vnl_sparse_matrix_pair, bool>
                       ~~~~~^~~~~~~~~~~~~~~
                            __binary_function
/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: note: '__binary_function' declared here
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
^
1 error generated.
```
