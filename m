From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaBuild: allow nix unstable version format
Date: Sun, 02 Jun 2024 22:33:54 +0000
Message-ID: <316726.rc1623664019@nixpkgs.nixlore.dev>
In-Reply-To: <316726.rc1623651939@nixpkgs.nixlore.dev>
References: <316726@nixpkgs.nixlore.dev> <316726.rc1623651939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316726#discussion_r1623664019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -96,17 +113,17 @@ genericBuild ({
>          -L "$NIX_BUILD_TOP/package-build" \
>          -l "$melpa2nix" \
>          -f melpa2nix-build-package \
> -        $ename $version $commit
> +        $ename $melpaVersion $commit

This was mostly a reaction of 50% skeptic plus 50% amazed.
