From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/komga: add service hardening and misc format changes.
Date: Fri, 01 Mar 2024 09:41:18 +0000
Message-ID: <292477.c1972848224@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477#issuecomment-1972848224
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the hardening (mostly) seems fine to me komga I'm not sure a `ProtectHome` is a good idea in this case, at least without informing the user, as I can see someone blindly adding mangas/comics/epubs to their home folder and giving groups permissions to komga.

I'm personally not affected by it but food for thought on whether we apply this sandboxing and, if so, how to document it?

No hard thought on any of the other reformatting.
Testing it, it seems to work fine to me.
