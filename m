From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:21:44 +0000
Message-ID: <374527.rc2001452523@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001452523
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +         year        = "2004",
> +         school      = "Technische {Universit\"at} Berlin",
> +         url         = "http://www.zib.de/Publications/abstracts/ZR-04-58/",
> +         note        = "ZIB-Report 04-58",
> +      }
> +    '';
> +    license = lib.licenses.lgpl3;
> +    homepage = "https://zimpl.zib.de";

```suggestion
    homepage = "https://zimpl.zib.de";
    mainProgram = "zimpl";
```
