From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg1orig: drop, perlPackages.GnuPG: drop
Date: Thu, 07 Aug 2025 21:00:07 +0000
Message-ID: <372786.c3165688678@nixpkgs.nixlore.dev>
In-Reply-To: <372786@nixpkgs.nixlore.dev>
References: <372786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372786#issuecomment-3165688678
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we do not, it is still possible to pull deprecated/old software using an old nixpkgs pin if needed.
nixpkgs cannot keep all the old software around, we do not have enough "workpower" to properly maintain it especially when it concerns security sensitive software.
