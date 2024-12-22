From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Sun, 22 Dec 2024 21:27:41 +0000
Message-ID: <363930.rc1895063136@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.813e4811fdcc@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.813e4811fdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1895063136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoModule {
> +  pname = "authentik-proxy-outpost";
> +  inherit (authentik) version src;
> +
> +  vendorHash = "sha256-FyRTPs2xfostV2x03IjrxEYBSrsZwnuPn+oHyQq1Kq0=";
> +
> +  CGO_ENABLED = 0;

```suggestion
  env.CGO_ENABLED = 0;
```
