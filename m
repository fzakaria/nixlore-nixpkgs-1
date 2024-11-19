From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-smash: init at 0.1.1
Date: Tue, 19 Nov 2024 17:20:31 +0000
Message-ID: <351949.rc1848761183@nixpkgs.nixlore.dev>
In-Reply-To: <351949.rc1848026055@nixpkgs.nixlore.dev>
References: <351949@nixpkgs.nixlore.dev> <351949.rc1848026055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351949#discussion_r1848761183
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-smash/package.nix b/pkgs/by-name/gi/git-smash/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  installShellFiles,
> +  makeWrapper,
> +  fuzzyMatcherPackage ? fzf, # can use either fzf or skim as a fuzzy matcher

Ok then, changed as proposed. I don't really get the "trigger useless rebuilds" part though. Could you please explain this?
