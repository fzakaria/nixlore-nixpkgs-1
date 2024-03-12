From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixos option to allow changing sane backend settings
Date: Tue, 12 Mar 2024 06:21:20 +0000
Message-ID: <295008.c1990812579@nixpkgs.nixlore.dev>
In-Reply-To: <295008@nixpkgs.nixlore.dev>
References: <295008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295008#issuecomment-1990812579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh now I understand. I think that [this module](https://github.com/michalrus/dotfiles/blob/master/modules/sane-extra-config/default.nix) by @michalrus, also mentioned in #17411 could do the job. I would have created a PR myself but I'm not sure how to test it.
