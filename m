From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sun, 09 Jun 2024 18:34:28 +0000
Message-ID: <309156.rc1632367469@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632367469
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,313 @@
> [...]
> +        type = lib.types.str;
> +        default = "alist";
> +        description = "Alist group name.";
> +      };
> +
> +      stateDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "/var/lib/alist/data";

```suggestion
        default = "/var/lib/alist/";
```
