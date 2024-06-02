From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Sun, 02 Jun 2024 16:00:13 +0000
Message-ID: <312465.rc1623499009@nixpkgs.nixlore.dev>
In-Reply-To: <312465.patch.be9f031dac81@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev> <312465.patch.be9f031dac81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#discussion_r1623499009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      webOS CLI (Command Line Interface) provides a collection of commands used for creating, packaging, installing,
> +      and launching web apps in the command line environment. The CLI allows you to develop and test your app without using
> +      a specific IDE.
> +    '';
> +    mainProgram = "ares";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rucadi ];
> +    platforms = lib.platforms.all;

```suggestion
```
buildNpmPackage limits that already to a smaller list of platforms
