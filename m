From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nosqlbooster4mongo: init at 10.0.3
Date: Tue, 05 Nov 2024 14:56:00 +0000
Message-ID: <293885.rc1829503222@nixpkgs.nixlore.dev>
In-Reply-To: <293885.patch.b12e846f30c6@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev> <293885.patch.b12e846f30c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885#discussion_r1829503222
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  extraInstallCommands = let
> +    appimageContents = appimageTools.extract {
> +      inherit pname version src;
> +    };
> +  in ''
> +    mkdir -p $out/share/applications $out/share/pixmaps
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}

```suggestion
```
Think this is done automatically with newer appimage tools.
