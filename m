From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 19:41:49 +0000
Message-ID: <270294.c1841503405@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841503405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct. These users should actively avoid `pkgs` as part of an entrypoint into NixOS, to avoid confusion and generally for the [Interface Segregation Principle](https://en.wikipedia.org/wiki/Interface_segregation_principle).

It's a pretty bad experience to only become a user later though. And I don't think there needs to be a reason to make overlays/config read-only. At least `overlays` can be appended to an existing `pkgs` with `.appendOverlays` or `.extends`. We do need something similar for `config` though.
