From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 13 Mar 2024 12:37:58 +0000
Message-ID: <293722.c1994297710@nixpkgs.nixlore.dev>
In-Reply-To: <293722@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#issuecomment-1994297710
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First thing is to look at https://nixpk.gs/pr-tracker.html?pr=293722
I wish we could have something similar integrated in Nix, but it's not yet the case.

Since you're using `nix-shell`, I guess you're using Nix channels right ?
Are they up-to-date?
Did you run `nix-channel --update` before?

If you're using flake, you can do: `nix shell github:NixOS/nixpkgs#clipse` (that works for me!)

I invite you to read this page: https://nixos.wiki/wiki/Nix_channels it might help people understand what's happening after a PR is merged. FYI, this is also sometimes complicated for me since most of the process are not correctly documented.
