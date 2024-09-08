From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:27:17 +0000
Message-ID: <330708.rc1749393808@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694345979@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694345979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749393808
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +        description = ''Controls whether the systemplate and lotemplate contents are mounted or not, which is much faster than the default of linking/copying each file.'';
> +      };
> +
> +      mount_namespaces = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''Use mount namespaces instead of coolmount.'';
> +      };

Enabled by default in the updated commit.
