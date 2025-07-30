From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.modularcalculator: init at 1.5.0
Date: Wed, 30 Jul 2025 21:06:22 +0000
Message-ID: <412879.rc2243858128@nixpkgs.nixlore.dev>
In-Reply-To: <412879.rc2119245233@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev> <412879.rc2119245233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879#discussion_r2243858128
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pyyaml
> +    scipy
> +  ];
> +
> +  dependencies = [ strct ];
> +

@Aleksanaa do the last changes remove the need for adding `unittestCheckHook`?
