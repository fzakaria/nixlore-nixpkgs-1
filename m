From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshot: init at 1.2.3
Date: Sat, 18 Nov 2023 10:33:14 +0000
Message-ID: <268237.rc1398185202@nixpkgs.nixlore.dev>
In-Reply-To: <268237.patch.849bbaedae49@nixpkgs.nixlore.dev>
References: <268237@nixpkgs.nixlore.dev> <268237.patch.849bbaedae49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268237#discussion_r1398185202
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Gustash/hyprshot";
> +    description = "Hyprshot is an utility to easily take screenshots in Hyprland using your mouse.";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
Just `licenses.gpl3` is deprecated
