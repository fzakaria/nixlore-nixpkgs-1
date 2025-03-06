From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:05:16 +0000
Message-ID: <371906.rc1983832896@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983832896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      yarn config set --json supportedArchitectures.cpu '["arm64", "x64"]'
> +      runHook postBuild
> +    '';
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r yarnCache/v6 $out
> +      cp -r node_modules $out
> +    '';

```suggestion

    installPhase = ''
      mkdir -p $out
      cp -r yarnCache/v6 $out
      cp -r node_modules $out
    '';

```
