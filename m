From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grpc: 1.60.0 -> 1.61.0
Date: Sat, 03 Feb 2024 14:29:12 +0000
Message-ID: <285921.c1925343047@nixpkgs.nixlore.dev>
In-Reply-To: <285921@nixpkgs.nixlore.dev>
References: <285921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285921#issuecomment-1925343047
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a nixpkgs review that is stuck at the moment for some reason.
It seems though as grpc-1.61 is failing in the build phase on x86_64-linux, did you manage to build it on your local ?
(I ran the review when this was based off of master, so that might be because of some missing fixes).
(on the face of it, no problem with this change. Note that some of the grpcio python libs update have already hit master).
