From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Thu, 02 Jan 2025 16:10:07 +0000
Message-ID: <369997.c2568015435@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-2568015435
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `lib.meta.lowPrio` or `lib.meta.hiPrio`.
See https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.lowPrio .
