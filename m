From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edex-ui: init to 2.2.8
Date: Thu, 02 Jan 2025 14:44:01 +0000
Message-ID: <344553.rc1900947228@nixpkgs.nixlore.dev>
In-Reply-To: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev> <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553#discussion_r1900947228
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  lib,
> +}:
> +appimageTools.wrapType2 rec {
> +  pname = "edex-ui";
> +  name = "eDEX-UI";

```suggestion
```
name is automatically computed as `"$pname-$version"`.
Use eDEX-UI directly below.
