From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realvnc-vnc-viewer: 7.5.1 -> 7.12.0 && move to by-name/
Date: Wed, 03 Jul 2024 05:38:24 +0000
Message-ID: <323949.rc1663518517@nixpkgs.nixlore.dev>
In-Reply-To: <323949.patch.e4da2fc8367c@nixpkgs.nixlore.dev>
References: <323949@nixpkgs.nixlore.dev> <323949.patch.e4da2fc8367c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323949#discussion_r1663518517
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
> @@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    src = fetchurl rec {
>        name = "VNC-Viewer-${finalAttrs.version}-MacOSX-universal.dmg";
>        url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
> -      sha256 = "0k72fdnx1zmyi9z5n3lazc7s70gcddxq0s73akp0al0y9hzq9prh";
> +      sha256 = "1i9mly54qqxhiy6z9p0q8px3n1rc014vdxjzsmn3mx25q11gd845";

```suggestion
      hash = "";
```

Use SRI hash instead (you have to regenerate it)
