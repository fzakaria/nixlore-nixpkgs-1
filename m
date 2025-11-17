From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Mon, 17 Nov 2025 03:50:30 +0000
Message-ID: <364796.c3539843082@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3539843082
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for merging! I'm attempting to use this package from nixpkgs now but it seems to have some issue finding the standard headers. Has someone seen this before - I'll dig in if not.

Strange, I'm seeing the same.

Working fine in the [game preservation flake](https://github.com/Whovian9369/nix-game-preservation/blob/main/redumper/package.nix), might need to integrate some changes from that. LLVM18? `nix run github:Whovian9369/nix-game-preservation#redumper`
