From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: add compass and static sources
Date: Wed, 14 Aug 2024 04:11:20 +0000
Message-ID: <329654.rc1716284552@nixpkgs.nixlore.dev>
In-Reply-To: <329654.patch.99c6ec49a8b7@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev> <329654.patch.99c6ec49a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654#discussion_r1716284552
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -157,6 +211,23 @@ in
>          '';
>        };
>  
> +      staticSource = mkOption {
> +        type = pathModule;

We can and should provide structured configuration options for this.
