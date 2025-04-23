From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2025-04-14 -> 0-unstable-2025-04-23
Date: Wed, 23 Apr 2025 15:17:43 +0000
Message-ID: <401058.rc2056296648@nixpkgs.nixlore.dev>
In-Reply-To: <401058.rc2056142275@nixpkgs.nixlore.dev>
References: <401058@nixpkgs.nixlore.dev> <401058.rc2056142275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401058#discussion_r2056296648
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
> @@ -7,13 +7,13 @@
> [...]
>  stdenvNoCC.mkDerivation rec {
>    pname = "nu_scripts";
> -  version = "0-unstable-2025-04-14";
> +  version = "0-unstable-2025-04-23";
>  
>    src = fetchFromGitHub {
>      owner = "nushell";
>      repo = pname;

Done
