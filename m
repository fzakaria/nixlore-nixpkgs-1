From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Tue, 31 Dec 2024 04:11:53 +0000
Message-ID: <369540.rc1899906540@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc1899880088@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc1899880088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1899906540
X-GitHub-Login: theverygaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/cmake-fix.patch b/pkgs/by-name/sa/satdump/cmake-fix.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 46070104..e7aa5a5a 100644
> +--- a/src-core/CMakeLists.txt
> ++++ b/src-core/CMakeLists.txt
> +@@ -34,7 +34,7 @@ if(MSVC OR BUILD_MSVC)
> +     target_compile_definitions(satdump_core PUBLIC LIBRARIES_PATH="./")
> + else()
> +     target_compile_definitions(satdump_core PUBLIC RESOURCES_PATH="${CMAKE_INSTALL_PREFIX}/share/satdump/")
> +-    target_compile_definitions(satdump_core PUBLIC LIBRARIES_PATH="${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/satdump/")

> Did you try to upstream this patch?

There is an issue on this, https://github.com/SatDump/SatDump/issues/900 - this patch is likely no longer needed whenever the next release comes out
