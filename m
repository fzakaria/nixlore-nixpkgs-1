From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: 0.2.2 -> 0.2.3
Date: Fri, 26 Jul 2024 19:18:26 +0000
Message-ID: <326342.rc1693492600@nixpkgs.nixlore.dev>
In-Reply-To: <326342.patch.cb15b280ab09@nixpkgs.nixlore.dev>
References: <326342@nixpkgs.nixlore.dev> <326342.patch.cb15b280ab09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326342#discussion_r1693492600
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo-rs/default.nix b/pkgs/tools/security/sudo-rs/default.nix
> @@ -11,15 +11,15 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "sudo-rs";
> -  version = "0.2.2";
> +  version = "0.2.3";
>  
>    src = fetchFromGitHub {
> -    owner = "memorysafety";
> +    owner = "trifectatechfoundation";

Fix meta.homepage as well please
