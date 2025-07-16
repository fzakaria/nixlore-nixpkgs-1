From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject: Fails to cross compile
Date: Wed, 16 Jul 2025 08:59:01 +0000
Message-ID: <424426.c3077626369@nixpkgs.nixlore.dev>
In-Reply-To: <424426@nixpkgs.nixlore.dev>
References: <424426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424426#issuecomment-3077626369
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why "moreutils" is a dependency here? https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/php/builders/v2/hooks/default.nix

Cant find any usage of it in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh etc

Is it still required as a dependency for the builder?
