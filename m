From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sun, 19 Jan 2025 20:00:25 +0000
Message-ID: <371032.c2601001276@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2601001276
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created PRs for the failing builds of `haskellPackages.http2-client`, `haskellPackages.ihp-hsx` and `haskellPackages.minio-hs` via https://github.com/NixOS/nixpkgs/pull/375138 https://github.com/NixOS/nixpkgs/pull/375139 and https://github.com/NixOS/nixpkgs/pull/375135

For `haskellPackages.push-notify-apn` a new hackage release is coming in a few mins. So will be fixed after the next hackage bump.
