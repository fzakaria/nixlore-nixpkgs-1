From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] deepin desktop environment: 2024.09 update
Date: Tue, 03 Sep 2024 11:18:59 +0000
Message-ID: <338402.rc1741882644@nixpkgs.nixlore.dev>
In-Reply-To: <338402.patch.b24f36864244@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev> <338402.patch.b24f36864244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402#discussion_r1741882644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-tray-loader/default.nix b/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dde-tray-loader";
> +  version = "0.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = "dde-tray-loader";
> +    rev = "${finalAttrs.version}";

```suggestion
    rev = finalAttrs.version;
```
