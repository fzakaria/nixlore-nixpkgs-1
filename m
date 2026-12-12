From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64: enable arm64ec and preserve ARM64X headers on aarch64-linux
Date: Sat, 12 Dec 2026 03:29:35 +0000
Message-ID: <601129.c7643439266@nixpkgs.nixlore.dev>
In-Reply-To: <601129@nixpkgs.nixlore.dev>
References: <601129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601129#issuecomment-7643439266
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the issue still occur with https://github.com/NixOS/nixpkgs/pull/598316?

I’m not seeing it on Darwin, but Darwin uses (more or less) LLVM binutils, so I might have missed it. It would be good to get some testing from aarch64-linux users.
