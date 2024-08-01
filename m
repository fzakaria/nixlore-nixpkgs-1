From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils (i686-linux)
Date: Thu, 01 Aug 2024 20:57:23 +0000
Message-ID: <329218.c2263978978@nixpkgs.nixlore.dev>
In-Reply-To: <329218@nixpkgs.nixlore.dev>
References: <329218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329218#issuecomment-2263978978
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we pick latest eval of, say, `wine`: https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.wine.x86_64-linux and look at Build Dependencies tab this would be an example build: https://hydra.nixos.org/build/266242457/nixlog/37

You can try to diff your log against it to see where the discrepancy crops up. Might be related to the abilty to collect crash dumps.
