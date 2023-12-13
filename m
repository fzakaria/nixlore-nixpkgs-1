From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/modules: A round of assorted performance improvements
Date: Wed, 13 Dec 2023 11:02:01 +0000
Message-ID: <273737.c1853703159@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737#issuecomment-1853703159
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/273935 is better regarding the performance of meta checks.
The changes in `check-meta.nix` from this PR could be dropped if https://github.com/NixOS/nixpkgs/pull/273935 was to get merged.

The other changes are still worthwhile for better NixOS evaluation performance.
