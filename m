From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cryptodev: 1.13 -> 1.14
Date: Fri, 29 Nov 2024 20:32:17 +0000
Message-ID: <359871.c2508623748@nixpkgs.nixlore.dev>
In-Reply-To: <359871@nixpkgs.nixlore.dev>
References: <359871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359871#issuecomment-2508623748
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `linuxKernel.packages.linux_latest_libre.cryptodev` failure is unrelated. `linuxKernel.kernels.linux_latest_libre` is currently b0rken. See #359464.
