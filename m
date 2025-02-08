From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 08 Feb 2025 00:34:35 +0000
Message-ID: <369283.rc1947355227@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.8149e604ef4d@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.8149e604ef4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1947355227
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4050,6 +4050,11 @@
>      name = "CherryKitten";
>      keys = [ { fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F"; } ];
>    };
> +  cherrypiejam = {
> +    github = "cherrypiejam";
> +    githubId = 46938348;
> +    name = "Gongqi Huang";
> +  };

Needs to be split into its own commit: `maintainers: add cherrypiejam`.
