From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 03:04:56 +0000
Message-ID: <371977.rc1906294184@nixpkgs.nixlore.dev>
In-Reply-To: <371977.rc1906256764@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.rc1906256764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1906294184
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,36 +1,27 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "sirula";
> -  version = "1.0.0-unstable-2023-09-02";
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "DorianRudolph";
>      repo = pname;

thanks, removed along with `rec`
