From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_19: 19.1.5 -> 19.1.6
Date: Wed, 18 Dec 2024 05:37:38 +0000
Message-ID: <366057.c2550386580@nixpkgs.nixlore.dev>
In-Reply-To: <366057@nixpkgs.nixlore.dev>
References: <366057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366057#issuecomment-2550386580
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't build `clang_{12,13,14}` with this PR on `x86_64-linux`. They all fail in `tblgen`. In process of building `clang_19`.

I suspect tablegen issue is due to: https://github.com/NixOS/nixpkgs/pull/362384
