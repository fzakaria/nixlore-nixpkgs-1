From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Fri, 10 Oct 2025 23:39:21 +0000
Message-ID: <415487.c3392592675@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-3392592675
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make sense for `nix-shell` to use bash to set up the environment, but then exec the user’s shell for interactive use.
