From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: update descriptions and examples
Date: Mon, 24 Feb 2025 13:47:15 +0000
Message-ID: <383702.rc1967673375@nixpkgs.nixlore.dev>
In-Reply-To: <383702.patch.5e8d9d3131a2@nixpkgs.nixlore.dev>
References: <383702@nixpkgs.nixlore.dev> <383702.patch.5e8d9d3131a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383702#discussion_r1967673375
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -23,28 +23,30 @@ in
> [...]
> +          the system-wide control file for xonsh.
> +        '';
>          type = lib.types.lines;
>        };
>  
>        extraPackages = lib.mkOption {
>          default = (ps: [ ]);
> +        defaultText = "ps: [ ]";

```suggestion
        defaultText = lib.literalExpression "ps: [ ]";
```
