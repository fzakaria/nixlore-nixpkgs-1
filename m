From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: add --mailErrorSummaryTo
Date: Mon, 29 Apr 2024 18:56:26 +0000
Message-ID: <305386.rc1583590100@nixpkgs.nixlore.dev>
In-Reply-To: <305386.patch.3accf6d393ba@nixpkgs.nixlore.dev>
References: <305386@nixpkgs.nixlore.dev> <305386.patch.3accf6d393ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305386#discussion_r1583590100
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -315,6 +315,14 @@ in
>          '';
>        };
>  
> +      mailErrorSummaryTo = mkOption {
> +        type = str;
> +        default = "";
> +        description = lib.mdDoc ''

```suggestion
        description = ''
```
