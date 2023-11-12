From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsec-bin: 150-90c -> 150-91a
Date: Sun, 12 Nov 2023 21:13:44 +0000
Message-ID: <266745.c1807241347@nixpkgs.nixlore.dev>
In-Reply-To: <266745@nixpkgs.nixlore.dev>
References: <266745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266745#issuecomment-1807241347
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `.so` that comes with the package then wouldn't work with it (even once [updated to 150_90c](https://github.com/NixOS/nixpkgs/pull/264046) it won't be new enough), which makes this _feel_ wrong, but it's also likely to be replaced and auto-updated to 150-91 anyway... Including both `ffmpeg_4` and `ffmpeg_5` is technically also an option but seems overly excessive. Given that it still works with `ffmpeg_4`, it's not necessarily a problem to wait to do this until the next package update past 150-91, and one could override until then if desired but... Not sure, that makes me feel a bit torn here.

~~Checked their debian binary which was still on 150-90c right now. How long does the binary usually lag behind the actual current version?~~
I was told that the rollout for 91 should complete somewhen around this or next week. We can hold off on this before getting the version bumped, else people might be stuck on 90c with ffmpeg5.
