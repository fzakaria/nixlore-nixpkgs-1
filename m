From: "elsirion" <elsirion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.5.1 -> 0.7.1
Date: Thu, 08 May 2025 09:03:48 +0000
Message-ID: <397967.rc2079235301@nixpkgs.nixlore.dev>
In-Reply-To: <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
References: <397967@nixpkgs.nixlore.dev> <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397967#discussion_r2079235301
X-GitHub-Login: elsirion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -10,17 +10,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "fedimint";
> -  version = "0.5.1";
> +  version = "0.7.0";

We just released v0.7.1 with some bug fixes and dep updates, let's bump it
