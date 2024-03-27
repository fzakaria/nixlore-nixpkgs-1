From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: init at 0.7.22
Date: Wed, 27 Mar 2024 22:44:43 +0000
Message-ID: <299465.rc1542124286@nixpkgs.nixlore.dev>
In-Reply-To: <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
References: <299465@nixpkgs.nixlore.dev> <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299465#discussion_r1542124286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --add-flags $out/lib/node_modules/antares/main.js
> +  '';
> +  dontNpmBuild = true;
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
> +
> +  meta = with lib; {
> +    description = "A modern, fast and productivity driven SQL client with a focus in UX ";

```suggestion
    description = "Modern, fast and productivity driven SQL client with a focus in UX";
```
