From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Sun, 29 Dec 2024 03:08:29 +0000
Message-ID: <368968.c2564596543@nixpkgs.nixlore.dev>
In-Reply-To: <368968@nixpkgs.nixlore.dev>
References: <368968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368968#issuecomment-2564596543
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is very strange - i would have expected this if `nan`, used by `cpu-features`, didn't support node 22, but the version of `cpu-features` that's in `immich`'s `package-lock.json` is `0.0.10`, which pulls the `nan` that *does* support node 22. I'll try to dig into this too.
