From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:42:32 +0000
Message-ID: <287565.rc1485194916@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485194916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,233 @@
> [...]
> +          '';
> +        };
> +      };
> +
> +      nginx = {
> +        enable = mkEnableOption (mdDoc ''
> +          exposing Pingvin Share with a Nginx reverse proxy.
> +        '');

```suggestion
        enable = mkEnableOption (mdDoc "exposing Pingvin Share with a Nginx reverse proxy");
```

The generated text will look like

	Wether to enable exposing Pingvin Share with a Nginx reverse proxy.

which reads strange
