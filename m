From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Sun, 26 Nov 2023 20:48:21 +0000
Message-ID: <268800.c1826892646@nixpkgs.nixlore.dev>
In-Reply-To: <268800@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#issuecomment-1826892646
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, that'll probably be an issue - you are right.

At some point (1.4.0 iirc) distrobox literally copied the entrypoint etc into the container at runtime (`distrobox enter`). Maybe that's worth exploring again (upstream?)

Edit found the code piece: https://github.com/89luca89/distrobox/commit/52a34fbd52e1f0f035657b167ebe997d41db0993?w=1#diff-2e56cfeed5d9dbe80caa0114162b90f700f30d4ca5d840583a6b34f2ce80184dR448-R450
