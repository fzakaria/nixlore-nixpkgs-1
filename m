From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: 1.0.7 -> 1.0.8
Date: Sun, 17 Mar 2024 16:53:46 +0000
Message-ID: <294644.c2002537267@nixpkgs.nixlore.dev>
In-Reply-To: <294644@nixpkgs.nixlore.dev>
References: <294644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294644#issuecomment-2002537267
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lukegb wrt the concerns we discussed, does https://hydra.nixos.org/build/253333786 show that the installer tests are _already failing_ in the same place as the ofborg run you performed with the above comment?

Good timing; you commented just as I was investigating ^^

Yes, I think nixosTests.installer.bcache is broken at HEAD. This is... surprising and unfortunate.

In any case, I don't think this makes the situation any worse, LGTM, ship it, whatever.
