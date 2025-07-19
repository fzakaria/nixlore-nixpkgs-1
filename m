From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 20:34:36 +0000
Message-ID: <424177.c3092558486@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#issuecomment-3092558486
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is something that `__darwinAllowLocalNetworking` might help with. Likely not since it's a remote host, but it took me a while before I found out about this argument.

Sorry for the drive-by (I'm on mobile), but this has gotten me past a few checkPhase errors in the past, so thought I'd throw it out there. Thanks for the work on this package!
