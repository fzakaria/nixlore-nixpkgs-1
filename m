From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-01-19 -> 0-unstable-2024-02-28
Date: Wed, 24 Jul 2024 17:22:18 +0000
Message-ID: <288627.rc1690177714@nixpkgs.nixlore.dev>
In-Reply-To: <288627.patch.94e65456eb99@nixpkgs.nixlore.dev>
References: <288627@nixpkgs.nixlore.dev> <288627.patch.94e65456eb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288627#discussion_r1690177714
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -23,47 +21,51 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-edit";
> -  version = "0-unstable-2024-01-19";
> +  version = "unstable-2024-02-28";

Why was the leading `0-` removed here?
