From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-studio: init at 3.1.0
Date: Sat, 29 Jun 2024 15:12:35 +0000
Message-ID: <268959.rc1659860418@nixpkgs.nixlore.dev>
In-Reply-To: <268959.patch.b5aefaee8bb6@nixpkgs.nixlore.dev>
References: <268959@nixpkgs.nixlore.dev> <268959.patch.b5aefaee8bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268959#discussion_r1659860418
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gb-studio/default.nix b/pkgs/development/tools/gb-studio/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +appimageTools.wrapType2 rec {
> +  pname = "gb-studio";
> +  version = "3.1.0";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/chrismaltby/${pname}/releases/download/v${version}/${pname}-linux.AppImage";

```suggestion
      "https://github.com/chrismaltby/gb-studio/releases/download/v${version}/gb-studio-linux.AppImage";
```
