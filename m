From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 20:18:08 +0000
Message-ID: <379702.rc1957184912@nixpkgs.nixlore.dev>
In-Reply-To: <379702.rc1957182867@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.rc1957182867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957184912
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
> @@ -2,58 +2,81 @@
> [...]
> +  version = "142";
>  
>    src = fetchFromGitHub {
>      owner = "ares-emulator";
>      repo = "ares";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-iNcoNdGw/DfYc9tsOGsPYoZLhVwNzJe8bVotx6Rl0j4=";
> +    rev = "v142";

That was changed because initially I had moved the source and slang-shaders out of the derivation, and when I copied it back instead of doing what I was doing I forgot to change it back. Will fix in a sec.
