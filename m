From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.modularcalculator: init at 1.5.0
Date: Sun, 01 Jun 2025 09:26:02 +0000
Message-ID: <412879.rc2118936127@nixpkgs.nixlore.dev>
In-Reply-To: <412879.patch.b231dda38dec@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev> <412879.patch.b231dda38dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879#discussion_r2118936127
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pyyaml
> +    scipy
> +  ];
> +
> +  dependencies = [ strct ];
> +
> +  meta = {
> +    description = "Powerful modular calculator engine.";

```suggestion
    description = "Powerful modular calculator engine";
```
