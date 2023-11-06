From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: 0.23.0 -> 0.24.0
Date: Mon, 06 Nov 2023 15:40:55 +0000
Message-ID: <263054.rc1383539757@nixpkgs.nixlore.dev>
In-Reply-To: <263054.rc1375271817@nixpkgs.nixlore.dev>
References: <263054@nixpkgs.nixlore.dev> <263054.rc1375271817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263054#discussion_r1383539757
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/trust-dns/default.nix b/pkgs/servers/dns/trust-dns/default.nix
> @@ -7,15 +7,15 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "trust-dns";
> -  version = "0.23.0";
> +  version = "0.24.0";
>  
>    src = fetchFromGitHub {
>      owner = "bluejekyll";
>      repo = "trust-dns";

✅ done
