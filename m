From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendDerivation: Add derivation attribute
Date: Tue, 16 Jan 2024 14:02:41 +0000
Message-ID: <281161.c1893803266@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161#issuecomment-1893803266
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related is
- https://github.com/NixOS/nix/issues/9774.

I think we want `.derivation` to be the result of a clean derivation primop (ie not the one we have).
We should probably keep `pkg.derivation` minimal until we know how the primop result should look.
