From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pace: init at 0.15.2
Date: Sun, 14 Apr 2024 13:59:23 +0000
Message-ID: <303997.rc1564739021@nixpkgs.nixlore.dev>
In-Reply-To: <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
References: <303997@nixpkgs.nixlore.dev> <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303997#discussion_r1564739021
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pace/package.nix b/pkgs/by-name/pa/pace/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +        --zsh <($out/bin/pace setup completions zsh)
> +    '';
> +
> +    meta = {
> +      description = "Command-line program for mindful time tracking";
> +      homepage = "https://github.com/pace-rs/pace";
> +      license = lib.licenses.agpl3Only;
> +      maintainers = with lib.maintainers; [isabelroses];

```suggestion
      maintainers = with lib.maintainers; [isabelroses];
      mainProgram = "pace";
```
missed this earlier, apologies
