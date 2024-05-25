From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sat, 25 May 2024 17:56:49 +0000
Message-ID: <309156.rc1614791635@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1614791635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,307 @@
> [...]
> +        default = "/var/lib/alist/data";
> +        description = "Alist stores data and config file in this directory.";
> +      };
> +
> +      allowModify = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = "allow Alist store the settings to config file persistently";

```suggestion
        description = "Allow Alist to persist settings in the config file";
```
