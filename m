From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Fri, 23 Aug 2024 06:55:10 +0000
Message-ID: <309123.rc1728465990@nixpkgs.nixlore.dev>
In-Reply-To: <309123.r2256498072@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev> <309123.r2256498072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#discussion_r1728465990
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3855,6 +3855,16 @@
>        fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC";
>      }];
>    };
> +  codebam = {
> +      name = "Sean Behan";
> +      email = "codebam@riseup.net";
> +      matrix = "@codebam:fedora.im";

Looks like you're already in this list!
https://github.com/NixOS/nixpkgs/blob/8227d33e640683931af60099f4a5f9ce920fd3d5/maintainers/maintainer-list.nix#L3935
Because of this, `nixpkgs-review` fails
