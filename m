From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 02:34:51 +0000
Message-ID: <343618.rc1769698219@nixpkgs.nixlore.dev>
In-Reply-To: <343618.patch.a67ab24716a0@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev> <343618.patch.a67ab24716a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1769698219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    extraArgs = [
> +      "--version-regex"
> +      "cli-(.+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "CLI client for downloading your data from Ente.";

```suggestion
    description = "CLI client for downloading your data from Ente";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
