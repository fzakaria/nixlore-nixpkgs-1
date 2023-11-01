From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: 0.6.0 -> 0.7.0
Date: Wed, 01 Nov 2023 12:47:38 +0000
Message-ID: <263364.r1708149402@nixpkgs.nixlore.dev>
In-Reply-To: <263364@nixpkgs.nixlore.dev>
References: <263364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263364#pullrequestreview-1708149402
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The electron version is pinned to `electron_22` in [`pkgs/top-level/all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/c781d8d24ab46c61510f88b81177fa849f33448a/pkgs/top-level/all-packages.nix#L6241). Please change it to `electron_27` to match with upstream.
