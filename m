From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diagrams: fix add missing pngs
Date: Thu, 26 Jun 2025 14:10:09 +0000
Message-ID: <417585.rc2169171642@nixpkgs.nixlore.dev>
In-Reply-To: <417585.rc2152608308@nixpkgs.nixlore.dev>
References: <417585@nixpkgs.nixlore.dev> <417585.rc2152608308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417585#discussion_r2169171642
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>        url = "https://github.com/mingrammer/diagrams/commit/59b84698b142f5a0998ee9e395df717a1b77e9b2.patch";
>        hash = "sha256-/zV5X4qgHJs+KO9gHyu6LqQ3hB8Zx+BzOFo7K1vQK78=";
>      })
> +    # Fix poetry include, https://github.com/mingrammer/diagrams/pull/1128
> +    (fetchpatch {

> Could you help me understand your concern?

Have you noticed that this paragraph is just above the lines you referenced?

> Could you help me understand your concern?
> 
> > Patches referencing open pull requests will change when the PR is updated
> 
> Who do you imagine is going to update [mingrammer/diagrams#1128](https://github.com/mingrammer/diagrams/pull/1128)?

Could you read the sentence after that?

> and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
