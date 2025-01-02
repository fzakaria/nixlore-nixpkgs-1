From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edex-ui: init to 2.2.8
Date: Thu, 02 Jan 2025 14:44:52 +0000
Message-ID: <344553.rc1900948060@nixpkgs.nixlore.dev>
In-Reply-To: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev> <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553#discussion_r1900948060
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +appimageTools.wrapType2 rec {
> +  pname = "edex-ui";
> +  name = "eDEX-UI";
> +  version = "2.2.8";
> +  platform = "Linux-x86_64";
> +  src = fetchurl {
> +    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/${name}-${platform}.AppImage";

```suggestion
  src = fetchurl {
    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/eDEX-UI-Linux-x86_64.AppImage";
```
