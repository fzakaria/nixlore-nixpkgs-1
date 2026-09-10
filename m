From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Thu, 10 Sep 2026 15:58:18 +0000
Message-ID: <372597.c5621598212@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-5621598212
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with all things Nix: Can we patch it?
Maybe we can patch the bundler code to emit the sha256 in the Gemfile.lock --
