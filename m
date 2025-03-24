From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Mon, 24 Mar 2025 01:46:35 +0000
Message-ID: <390356.rc2009348082@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r2009348082
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/gaiasky.desktop -t $out/share/applications
> +    cp -r ${appimageContents}/*.png $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source 3D universe visualization software for desktop and VR with support for more than a billion objects.";
> +    homepage = "https://gaiasky.space";

```suggestion
    homepage = "https://gaiasky.space";
    changelog = "https://codeberg.org/gaiasky/gaiasky/releases/tag/${version}";
```
