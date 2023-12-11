From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Mon, 11 Dec 2023 16:44:19 +0000
Message-ID: <270294.c1850458718@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1850458718
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo `nixpkgs.overlays` should either be always supported (in which case you have to pay the performance penalty), or not supported at all (in which case you suffer modularity). I don't really care either way, but only supporting it sometimes sounds pretty bad.
