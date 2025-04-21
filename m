From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Mon, 21 Apr 2025 23:49:25 +0000
Message-ID: <397878.rc2053122013@nixpkgs.nixlore.dev>
In-Reply-To: <397878.patch.30667074d789@nixpkgs.nixlore.dev>
References: <397878@nixpkgs.nixlore.dev> <397878.patch.30667074d789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397878#discussion_r2053122013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      exit = 1; # Should exit with non-zero status when finding misspellings
> +    };
> +    updateScript = nix-update-script {
> +      attrPath = "pythonPackages.${pname}";
> +    };
> +  };
> +
> +  meta = {

Missing meta.mainProgram.
