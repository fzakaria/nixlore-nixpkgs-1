From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-cursors: init at 2021-08-01
Date: Sat, 22 Feb 2025 16:36:07 +0000
Message-ID: <383559.rc1966552431@nixpkgs.nixlore.dev>
In-Reply-To: <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev> <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559#discussion_r1966552431
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cursor theme inspired by layan gtk theme and based on capitaine-cursors";
> +    downloadPage = "https://github.com/vinceliuice/Layan-cursors/releases";

```suggestion
    changelog = "https://github.com/vinceliuice/Layan-cursors/releases/tag/${version}/CHANGELOG.md";
```
Download page isn't needed here, but changelog is
