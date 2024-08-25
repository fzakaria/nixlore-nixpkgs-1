From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 19:16:25 +0000
Message-ID: <337062.c2308962780@nixpkgs.nixlore.dev>
In-Reply-To: <337062@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#issuecomment-2308962780
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiskae Good for you now? For me it's fine as it is now.

Post the result of `NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nixpkgs-review -- pr --checkout commit 337062 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --eval local` so we can verify some obscure kernel isn't being broken, and then it looks good to me.
