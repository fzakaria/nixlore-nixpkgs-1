From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-term: 0-unstable-2024-04-15 -> 0-unstable-2024-07-24
Date: Wed, 24 Jul 2024 17:21:12 +0000
Message-ID: <329685.rc1690176473@nixpkgs.nixlore.dev>
In-Reply-To: <329685.patch.7f4f24ace23b@nixpkgs.nixlore.dev>
References: <329685@nixpkgs.nixlore.dev> <329685.patch.7f4f24ace23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329685#discussion_r1690176473
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -19,7 +19,7 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-term";
> -  version = "unstable-2024-04-14";
> +  version = "master";

Should be `0-unstable-2024-07-24`
