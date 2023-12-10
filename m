From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 2.1.0 -> 2.2.0
Date: Sun, 10 Dec 2023 18:57:28 +0000
Message-ID: <273362.r1774080499@nixpkgs.nixlore.dev>
In-Reply-To: <273362@nixpkgs.nixlore.dev>
References: <273362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273362#pullrequestreview-1774080499
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per upstream: 

> WARNING: I accidentally broke c++ ABI compatibility between 2.1.0 and 2.2.0. This is fixed here. There will likely be a 2.2.1 patch release. If you are packaging this software for distribution, you might want to skip packaging this version or make sure the above patch is applied in your build. For all the wrapper code, this has no impact whatsoever. Please join the discussion if you have comments regarding the situation.


Even though we're primarily from source, I'm not going to merge this for the sake of avoiding breakage for people who are using nix-ld or FHS envs, and since 2.2.1 is likely coming soon.
