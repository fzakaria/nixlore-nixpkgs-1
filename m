From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc7, gcc7Stdenv, gfortran7: remove old implementation
Date: Mon, 16 Sep 2024 10:12:20 +0000
Message-ID: <342242.c2352507106@nixpkgs.nixlore.dev>
In-Reply-To: <342242@nixpkgs.nixlore.dev>
References: <342242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342242#issuecomment-2352507106
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to wait until after branch‐off; see https://github.com/NixOS/nixpkgs/pull/342112.

I intend to remove GCCs 7 through 10 at that point to align with upstream’s support policy. (I have confirmed that all packages using GCC 9 should be possible to migrate off, and nothing uses 8. It’s possible 10 will have to stick around for now, depending on how that goes.)
