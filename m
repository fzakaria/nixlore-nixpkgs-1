From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kitty reproducibility fix
Date: Wed, 26 Mar 2025 15:15:26 +0000
Message-ID: <393392.r2717638474@nixpkgs.nixlore.dev>
In-Reply-To: <393392@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392#pullrequestreview-2717638474
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, Theresa. Thank you for making your first Outreachy contribution.

Please drop the [`kitty: ensure reproducibility by setting SOURCE_DATE_EPOCH`](https://github.com/NixOS/nixpkgs/pull/393392/commits/e5df6ea4d4652d76ff6ac81a486f447f2109028a) commit. There is no need to alter the Darwin stdenv when a build hook already does the same thing.
