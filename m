From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onyx: init at 20240928
Date: Mon, 10 Feb 2025 07:47:14 +0000
Message-ID: <376871.rc1948534926@nixpkgs.nixlore.dev>
In-Reply-To: <376871.patch.50c446cf2dfd@nixpkgs.nixlore.dev>
References: <376871@nixpkgs.nixlore.dev> <376871.patch.50c446cf2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376871#discussion_r1948534926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Convert songs between Clone Hero, Rock Band, and Guitar Hero";
> +    homepage = "https://github.com/mtolly/onyx";

```suggestion
    homepage = "https://github.com/mtolly/onyx";
    changelog = "https://github.com/mtolly/onyx/releases/tag/${version}";
```
