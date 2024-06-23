From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Sun, 23 Jun 2024 18:13:24 +0000
Message-ID: <321771.c2185258933@nixpkgs.nixlore.dev>
In-Reply-To: <321771@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#issuecomment-2185258933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That could be a nice thing for creating users declarative

Just want to mention here that if this suggestion is to be some kind of ensure*-style option, then it isn't declarative and I'm strongly against adding it to this module. See also https://github.com/NixOS/nixpkgs/pull/248334

If the VM tests still pass with OC_PASS removed (i.e. installing Nextcloud still works without it), I'd suggest to just drop it.
