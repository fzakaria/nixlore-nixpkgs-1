From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Recyclarr: build from source
Date: Mon, 12 Aug 2024 01:51:35 +0000
Message-ID: <334009.rc1713109983@nixpkgs.nixlore.dev>
In-Reply-To: <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
References: <334009@nixpkgs.nixlore.dev> <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334009#discussion_r1713109983
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    tests.version = testers.testVersion { package = recyclarr; };
> +  };
> +
> +  meta = with lib; {
> +    description = "Automatically sync TRaSH guides to your Sonarr and Radarr instances";
> +    homepage = "https://recyclarr.dev/";
> +    changelog = "https://github.com/recyclarr/recyclarr/releases/tag/v${version}";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
