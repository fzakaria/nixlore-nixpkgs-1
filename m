From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapscii: init at 0.3.1
Date: Sat, 11 Nov 2023 23:11:26 +0000
Message-ID: <266925.rc1390299103@nixpkgs.nixlore.dev>
In-Reply-To: <266925.patch.fda7293d15fe@nixpkgs.nixlore.dev>
References: <266925@nixpkgs.nixlore.dev> <266925.patch.fda7293d15fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266925#discussion_r1390299103
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapscii/package.nix b/pkgs/by-name/ma/mapscii/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-w/gTRritttShxrj6n6RzjCVin6TjJl+o/sVoBafAM+0=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "MapSCII is a Braille & ASCII world map renderer for your console - enter => telnet mapscii.me <= on Mac (brew install telnet) and Linux, connect with PuTTY on Windows";

```suggestion
    description = "MapSCII is a Braille & ASCII world map renderer for your console";
```
