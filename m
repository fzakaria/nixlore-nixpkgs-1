From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: init at 8.0.0
Date: Sat, 18 May 2024 14:13:20 +0000
Message-ID: <312665.rc1605796368@nixpkgs.nixlore.dev>
In-Reply-To: <312665@nixpkgs.nixlore.dev>
References: <312665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312665#discussion_r1605796368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier/package.nix b/pkgs/by-name/ca/catppuccinifier/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    desktopItems = [
> +      (makeDesktopItem {
> +        desktopName = "catppuccinifier";
> +        name = "catppuccinifier";
> +        exec = "catppuccinifier";

```suggestion
        exec = "catppuccinifier-gui";
```
