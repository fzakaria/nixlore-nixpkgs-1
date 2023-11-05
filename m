From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] athens: init at 0.12.1
Date: Sun, 05 Nov 2023 21:01:36 +0000
Message-ID: <265349.rc1382646281@nixpkgs.nixlore.dev>
In-Reply-To: <265349.patch.9c5825bd27f5@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev> <265349.patch.9c5825bd27f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349#discussion_r1382646281
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/athens.nix b/nixos/modules/services/development/athens.nix
> @@ -0,0 +1,918 @@
> [...]
> +
> +    group = mkOption {
> +      default = "athens";
> +      description = lib.mdDoc "Group under which athens runs";
> +      type = types.str;
> +    };
> +
> +    diskStorageRoot = mkOption {

How is this different from `storage.disk.rootPath`?
