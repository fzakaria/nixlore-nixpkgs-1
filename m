From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 19 Feb 2024 00:22:45 +0000
Message-ID: <287399.c1951502483@nixpkgs.nixlore.dev>
In-Reply-To: <287399@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#issuecomment-1951502483
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ckiee, I didn't mean any offense by implementing this code myself. If [your PR](https://github.com/NixOS/nixpkgs/pull/167388) has been working well, then should that be marked as non-draft and merged into nixpkgs instead (i.e. close this one)? I'm afraid I'm a bit confused as to what the current state of things is, or exactly which parts of your code you "wish I could've used" in this PR.

Edit: I was roughly following the `keyd` PR because (in my mind), both pieces of software seemed roughly similar (i.e. consisting of some application binary relating to hardware + some systemd service). Thus I wanted to try emulating it via some `services.logiops.enable` setting.
