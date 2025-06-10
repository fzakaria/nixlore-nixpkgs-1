From: "janvogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Tue, 10 Jun 2025 12:42:05 +0000
Message-ID: <415434.c2959052047@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2959052047
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame and I did some experiments regarding this issue. See https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954056352 might be relevant here. Our conclusion was, that the offending lines did not do anything of value before the last change, and now fail with OPs error. It seems like removing them altogether might be a good solution?
