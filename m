From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Wed, 06 Aug 2025 12:13:09 +0000
Message-ID: <401737.c3159915183@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3159915183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resurfaced on Hydra now:
https://hydra.nixos.org/build/303993276#tabs-buildsteps

It also fails for me locally, even on the current nixpkgs master.  EDIT: the current approach of _let's retry a few times_ isn't ideal.
