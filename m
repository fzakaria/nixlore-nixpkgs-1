From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell -p emacs30-nox" errors out
Date: Wed, 04 Dec 2024 15:27:12 +0000
Message-ID: <361611.c2517776865@nixpkgs.nixlore.dev>
In-Reply-To: <361611@nixpkgs.nixlore.dev>
References: <361611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361611#issuecomment-2517776865
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-24.11` and `nixos-unstable` have `emacs30-nox` while `nixos-24.05` does not.  

Presumably you are using `nixos-24.05`.  I just backported `emacs30-nox` (and other variants) to `nixos-24.05`.  It takes a few days for it to reach users.  You can check the progress here: https://nixpk.gs/pr-tracker.html?pr=361788.

Feel free to re-open this if you have further questions.
