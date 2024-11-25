From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Mon, 25 Nov 2024 18:16:33 +0000
Message-ID: <358685.c2498725702@nixpkgs.nixlore.dev>
In-Reply-To: <358685@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#issuecomment-2498725702
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an intentional change rather than bug, judging by https://github.com/NixOS/nix/commit/83c067c0fa0cc5a2dca440e5c986afe40b163802. Shall I just update the comments to point to that commit, rather than the issue at https://github.com/NixOS/nix/issues/11941  ?
