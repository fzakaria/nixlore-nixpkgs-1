From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rizin/Cutter: Add patch to disable PCRE2 JIT.
Date: Thu, 10 Oct 2024 11:25:52 +0000
Message-ID: <347699.rc1795244487@nixpkgs.nixlore.dev>
In-Reply-To: <347699.rc1795243852@nixpkgs.nixlore.dev>
References: <347699@nixpkgs.nixlore.dev> <347699.rc1795243852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347699#discussion_r1795244487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -60,6 +60,7 @@ let rizin = stdenv.mkDerivation rec {
>      ./librz-wrapper-support.patch
>  
>      ./0001-fix-compilation-with-clang.patch
> +    ./0002-disable-pcre2-jit.patch

If this is an update that needs to be done in Cutter, than a good place would be in their upstream repository.
