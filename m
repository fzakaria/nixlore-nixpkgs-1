From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: init at 1.8.8
Date: Sat, 26 Apr 2025 18:03:40 +0000
Message-ID: <399297.rc2061522148@nixpkgs.nixlore.dev>
In-Reply-To: <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
References: <399297@nixpkgs.nixlore.dev> <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399297#discussion_r2061522148
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  extraInstallCommands = ''
> +    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/xnviewmp.png
> +  '';
> +
> +  meta = {
> +    description = "Efficient multimedia viewer, browser and converter";
> +    changelog = "https://www.xnview.com/mantisbt/changelog_page.php";
> +    homepage = "https://www.xnview.com/en/xnviewmp/";

```suggestion
    homepage = "https://www.xnview.com/en/xnviewmp/";
    downloadPage = "https://download.xnview.com/old_versions/XnView_MP/";
```
