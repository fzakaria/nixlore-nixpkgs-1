From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Thu, 28 Dec 2023 02:18:48 +0000
Message-ID: <276866.rc1437333645@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1437333645
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,296 @@
> [...]
> +      type = package;
> +      default = pkgs.bupstash;
> +      defaultText = literalExpression "pkgs.bupstash";
> +      description = "The bupstash package used for backups.";
> +    };
> +
> +    server = {
> +      enable = mkEnableOption "a bupstash server.";

```suggestion
      enable = mkEnableOption "a bupstash server";
```

Here also: the `.` will be added automatically.
