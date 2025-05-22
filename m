From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newelle: init at 0.9.7
Date: Thu, 22 May 2025 05:16:17 +0000
Message-ID: <409626.rc2101647245@nixpkgs.nixlore.dev>
In-Reply-To: <409626.patch.364a4d0d44b6@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev> <409626.patch.364a4d0d44b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626#discussion_r2101647245
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    mesonCheckPhase
> +  '';
> +
> +  dontWrapGApps = true;
> +
> +  makeWrapperArgs = [
> +    "\${gappsWrapperArgs[@]}"
> +    "--suffix PATH : ${

```suggestion
    "--prefix PATH : ${
```

For purity of environment
