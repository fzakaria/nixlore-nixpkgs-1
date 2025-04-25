From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: init at 1.8.8
Date: Fri, 25 Apr 2025 22:18:34 +0000
Message-ID: <399297.rc2060957003@nixpkgs.nixlore.dev>
In-Reply-To: <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
References: <399297@nixpkgs.nixlore.dev> <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399297#discussion_r2060957003
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${desktopEntry}/share/applications/xnviewmp.desktop $out/share/applications/xnviewmp.desktop
> +    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/xnviewmp.png
> +  '';
> +
> +  meta = {
> +    description = "An efficient multimedia viewer, browser and converter";

```suggestion
    description = "Efficient multimedia viewer, browser and converter";
```
