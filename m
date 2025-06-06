From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:00:31 +0000
Message-ID: <413657.rc2132257905@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132257905
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    doInstallCheck = true;
> +
> +    passthru.updateScript = ./update.sh;
> +
> +    meta = {
> +      homepage = "https://expo.dev/orbit";
> +      description = "Accelerate your development workflow with one-click build launches and simulator management from your menu bar ";

Descriptions should make sense in the context of "[Package name] is a/an [description]", and "expo-orbit is an accelerate..." doesn't really make sense.

```suggestion
      description = "Manager of Android simulators and development projects";
```
