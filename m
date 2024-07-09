From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai-triton: fix triton.common.build
Date: Tue, 09 Jul 2024 13:53:53 +0000
Message-ID: <325843.rc1670574750@nixpkgs.nixlore.dev>
In-Reply-To: <325843.rc1670573361@nixpkgs.nixlore.dev>
References: <325843@nixpkgs.nixlore.dev> <325843.rc1670573361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325843#discussion_r1670574750
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -91,8 +91,7 @@ buildPythonPackage rec {
>          --replace "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
>          --replace "include(GoogleTest)" "find_package(GTest REQUIRED)"
> 
> -      cat << \EOF > python/triton/common/build.py
> -

ahh oops, sorry about that.
