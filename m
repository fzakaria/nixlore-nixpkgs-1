From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/16]_{folly,fizz,mvfst,wangle,fbthrift,fb303,edenc?= =?utf-8?q?ommon,watchman}:_2024.12.09.00_->_2025.01.06.00,_add_patches_fo?= =?utf-8?q?r_glog_=E2=89=A5_0.7.0?=
Date: Tue, 07 Jan 2025 07:51:53 +0000
Message-ID: <371610.rc1905035904@nixpkgs.nixlore.dev>
In-Reply-To: <371610.patch.05f5a382f788@nixpkgs.nixlore.dev>
References: <371610@nixpkgs.nixlore.dev> <371610.patch.05f5a382f788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371610#discussion_r1905035904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edencommon/glog-0.7.patch b/pkgs/by-name/ed/edencommon/glog-0.7.patch
> @@ -0,0 +1,27 @@
> [...]
> ++++ b/CMakeLists.txt
> +@@ -50,8 +50,7 @@
> +   "${CMAKE_CURRENT_SOURCE_DIR}/build/fbcode_builder/CMake"
> +   ${CMAKE_MODULE_PATH})
> + 
> +-find_package(Glog MODULE REQUIRED)
> +-include_directories(${GLOG_INCLUDE_DIR})
> ++find_package(Glog CONFIG REQUIRED)

Probably worth making pull requests for those.
