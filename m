From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mealie: 2.7.1 -> 2.8.0; python3Packages.ingredient-parser-nlp: init at 2.0.0
Date: Sun, 13 Apr 2025 16:49:36 +0000
Message-ID: <392158.rc2041163509@nixpkgs.nixlore.dev>
In-Reply-To: <392158.patch.278856535642@nixpkgs.nixlore.dev>
References: <392158@nixpkgs.nixlore.dev> <392158.patch.278856535642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392158#discussion_r2041163509
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -127,6 +107,9 @@ pythonpkgs.buildPythonApplication rec {
>  
>    nativeCheckInputs = with pythonpkgs; [ pytestCheckHook ];
>  
> +  # Needed for tests
> +  env.NLTK_DATA = nltk-data.averaged_perceptron_tagger_eng;

Same note.
