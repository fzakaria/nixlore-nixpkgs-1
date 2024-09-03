From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Tue, 03 Sep 2024 20:48:18 +0000
Message-ID: <306534.rc1742673768@nixpkgs.nixlore.dev>
In-Reply-To: <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1742673768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +        done
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fluent-design theme with blur effect and shadow";

```suggestion
    description = "Fluent-design theme with blur effect and shadow";
```
