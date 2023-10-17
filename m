From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: `phpDrv` in `nativeBuildInputs`
Date: Tue, 17 Oct 2023 09:29:16 +0000
Message-ID: <261595.c1766031013@nixpkgs.nixlore.dev>
In-Reply-To: <261595@nixpkgs.nixlore.dev>
References: <261595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261595#issuecomment-1766031013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, how about removing the `php` derivation from the hooks as well ? ([line 15 and 22 here](https://github.com/NixOS/nixpkgs/blob/6d84d21ffd30986ff180cdbf87aba41433369d98/pkgs/build-support/php/hooks/default.nix#L15))
