From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: 0.23.0 -> 0.24.0
Date: Sat, 28 Oct 2023 15:31:32 +0000
Message-ID: <263054.rc1375271817@nixpkgs.nixlore.dev>
In-Reply-To: <263054.patch.83bf3ed892ca@nixpkgs.nixlore.dev>
References: <263054@nixpkgs.nixlore.dev> <263054.patch.83bf3ed892ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263054#discussion_r1375271817
X-GitHub-Login: Stunkymonkey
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

we should adjust the repo as well: https://github.com/hickory-dns/hickory-dns
it was renamed and is redirecting
