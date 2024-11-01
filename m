From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 14:01:20 +0000
Message-ID: <352663.rc1825853940@nixpkgs.nixlore.dev>
In-Reply-To: <352663.rc1825788111@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.rc1825788111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825853940
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      };
> +
> +      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ py-pkgs.typing-extensions ];
> +    })
> +  );
> +
> +  # Not available in nixpkgs
> +  textual-autocomplete = py-pkgs.buildPythonPackage rec {

Yeah separate commit, and its fine to introduce in this PR
