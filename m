From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Regression test for libvirt NSS modules
Date: Mon, 01 Jul 2024 16:43:17 +0000
Message-ID: <323728.c2200606981@nixpkgs.nixlore.dev>
In-Reply-To: <323728@nixpkgs.nixlore.dev>
References: <323728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323728#issuecomment-2200606981
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, this test never seems to pass for me. I tried running it and it's just running into `ping: nixos: Name or service not known` repeatedly forever. If I `git checkout HEAD~` to go to the previous commit, then it passes as expected. Something seems to be wrong.

(I'd investigate further but I don't have time at the moment, sorry!)
