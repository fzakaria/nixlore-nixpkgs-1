From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 15:08:08 +0000
Message-ID: <380249.c2648308706@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2648308706
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last change, I managed to use the prisma cli from node_modules by patching the next config to include it in the final build. This avoids version mismatches with the one in nixpkgs.
Unfortunately we still need to override `prisma-engines`, but there's no way around that one. And I wanted to get the update script to handle pinning of `prisma-engines`, but there doesn't seem to exist a `prefetch-cargo-deps`, so that'll have to be done manually for now :pensive:
