From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-01 -> 2023-12-04
Date: Sun, 10 Mar 2024 14:47:57 +0000
Message-ID: <271698.c1987257723@nixpkgs.nixlore.dev>
In-Reply-To: <271698@nixpkgs.nixlore.dev>
References: <271698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271698#issuecomment-1987257723
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we backport this change to stable / release-23.11? Hydra is responsible for pulling in nix-2.17.1 there, which fails due to the CVE against versions below .18.

Opened https://github.com/NixOS/nixpkgs/pull/294753
