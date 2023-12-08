From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] emacs: set 29 as default version and remove 28
Date: Fri, 08 Dec 2023 15:19:43 +0000
Message-ID: <272822.c1847361887@nixpkgs.nixlore.dev>
In-Reply-To: <272822@nixpkgs.nixlore.dev>
References: <272822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272822#issuecomment-1847361887
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I remember the [nix-doom-emacs] issue affects all Emacs, not merely the newer ones.

It builds on 28 and doesn't on 29. The last successful nixpkgs update was 3 months ago and since then it's been blocking on the E29 build failing. I plan to fix the underlying issues _eventually_ but I've just been putting in the work here and there with no other takers for the most part.

> @ckiee mentioned that doom-emacs still doesn't work with emacs29 for some reason. I'd prefer to hold off on dropping emacs28 until next release.

I'd appreciate it if we did
