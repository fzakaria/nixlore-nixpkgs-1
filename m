From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpcleaner: init at 2.0.5-unstable-2025-04-25
Date: Tue, 03 Jun 2025 07:09:40 +0000
Message-ID: <406968.rc2122924553@nixpkgs.nixlore.dev>
In-Reply-To: <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
References: <406968@nixpkgs.nixlore.dev> <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406968#discussion_r2122924553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpcleaner/package.nix b/pkgs/by-name/wp/wpcleaner/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      helping with translation of articles coming from other wikis.
> +    '';
> +    homepage = "https://wpcleaner.toolforge.org/";
> +    downloadPage = "https://github.com/WPCleaner/wpcleaner";
> +    license = lib.licenses.asl20;
> +    mainProgram = "wpcleaner";
> +    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ jeancaspar ];

```suggestion
    maintainers = with lib.maintainers; [ jeancaspar ];
```
