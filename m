From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph (on `staging`)
Date: Tue, 31 Dec 2024 20:55:17 +0000
Message-ID: <359723.c2566707053@nixpkgs.nixlore.dev>
In-Reply-To: <359723@nixpkgs.nixlore.dev>
References: <359723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359723#issuecomment-2566707053
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, it doesn't seem present in 24.11 now - can others confirm?

Yeah, I'm able to substitute ceph directly from cache.nixos.org when I run `nix build nixpkgs/nixos-24.11#ceph`.

<hr>

For the record, once we get past the Python issue described here (which will be addressed by https://github.com/NixOS/nixpkgs/pull/369622), we're going to hit a C++ compilation issue. I've filed https://github.com/NixOS/nixpkgs/issues/369777 to track that.
