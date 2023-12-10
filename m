From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: set enableParallelChecking = false
Date: Sun, 10 Dec 2023 13:45:52 +0000
Message-ID: <272438.c1848970099@nixpkgs.nixlore.dev>
In-Reply-To: <272438@nixpkgs.nixlore.dev>
References: <272438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272438#issuecomment-1848970099
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs poke - were you able to see the test flakyness with all Nix versions, or only 2.3?

IIRC, there's been some stability improvements in the test suite, and some got backported to 2.3.17 (by @Ericson2314).

Would help to know if this still applies to the master branch, or if 2.3 is only missing some stability backports (and in that case, `enableParallelChecking` should only be set for 2.3).
