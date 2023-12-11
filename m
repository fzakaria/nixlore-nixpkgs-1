From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.73 breaks crate2nix cross compilation #313
Date: Mon, 11 Dec 2023 09:31:51 +0000
Message-ID: <267003.c1849649382@nixpkgs.nixlore.dev>
In-Reply-To: <267003@nixpkgs.nixlore.dev>
References: <267003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267003#issuecomment-1849649382
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got fixed in https://github.com/nix-community/crate2nix/pull/309 IIRC.

I poked in https://github.com/nix-community/crate2nix/pull/309#issuecomment-1849648325 if there can be a new crate2nix release, so we can bump it in nixpkgs.
