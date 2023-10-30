From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pandoc: remove GHC & haskell deps from closure, 5.2G => 250M
Date: Mon, 30 Oct 2023 19:19:56 +0000
Message-ID: <264423.c1785888783@nixpkgs.nixlore.dev>
In-Reply-To: <264423@nixpkgs.nixlore.dev>
References: <264423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264423#issuecomment-1785888783
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn : We'll have to be super careful when updating the pandoc pinned in the pandoc-cli-overlay https://github.com/NixOS/nixpkgs/blob/329b5329e262f487237f9f4ebd028dc634caa703/pkgs/development/haskell-modules/configuration-common.nix#L1850 and update this reference removal as well.

It'd be better to programatically retrieve the overlay reference from the pandoc-cli derivation, but I did not find a way to do it. Maybe I'm missing something obvious, in which case, feel free to push on that branch.
