From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Wed, 10 Jan 2024 20:13:24 +0000
Message-ID: <278412.rc1447919205@nixpkgs.nixlore.dev>
In-Reply-To: <278412.rc1447911442@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.rc1447911442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1447919205
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      "cpp_package/build.cmake" \
> +      "src/ml/build.cmake" \
> +      "src/board_controller/openbci/ganglion_bglib/build.cmake" \
> +      "src/utils/bluetooth/build.cmake" \
> +      "src/board_controller/build.cmake" \
> +      "src/board_controller/neuromd/brainbit_bglib/build.cmake" \
> +      "src/board_controller/muse/muse_bglib/build.cmake" \
> +      "src/data_handler/build.cmake"; do

not completely, it produces the output below

```
/nix/store/ainnpdma6klsb6wky4phj1n1z2zf0bqa-brainflow-5.11.0
 ├──inc
 │  ├──board_controller.h
 │  ├──board_info_getter.h
 │  ├──brainflow_array.h
 │  ├──brainflow_constants.h
 │  ├──brainflow_exception.h
 │  ├──brainflow_input_params.h
 │  ├──brainflow_model_params.h
 │  ├──data_handler.h
 │  ├──json.hpp
 │  ├──ml_module.h
 │  └──shared_export.h
 ├──include
 │  ├──board_shim.h
 │  ├──brainflow_array.h
 │  ├──brainflow_exception.h
 │  ├──data_filter.h
 │  └──ml_model.h
...
```
