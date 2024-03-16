From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bidict: minor fixes
Date: Sat, 16 Mar 2024 14:50:30 +0000
Message-ID: <296187.rc1527184202@nixpkgs.nixlore.dev>
In-Reply-To: <296187.patch.76ea2eb90fc9@nixpkgs.nixlore.dev>
References: <296187@nixpkgs.nixlore.dev> <296187.patch.76ea2eb90fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296187#discussion_r1527184202
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -28,31 +25,37 @@ buildPythonPackage rec {
> [...]
> -    homepage = "https://github.com/jab/bidict";
> -    changelog = "https://github.com/jab/bidict/blob/v${version}/CHANGELOG.rst";
> -    description = "Efficient, Pythonic bidirectional map data structures and related functionality";
> +    homepage = "https://bidict.readthedocs.io";
> +    changelog = "https://bidict.readthedocs.io/changelog.html";
> +    description = "The bidirectional mapping library for Python.";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ jakewaksbaum ];

@jbaum98, I'd be happy to add myself as a maintainer here in a followup PR if you'd like a hand.
