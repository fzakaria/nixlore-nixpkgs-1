From: "DamitusThyYeetus123" <DamitusThyYeetus123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Wed, 22 May 2024 21:38:27 +0000
Message-ID: <303969.c2125799070@nixpkgs.nixlore.dev>
In-Reply-To: <303969@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#issuecomment-2125799070
X-GitHub-Login: DamitusThyYeetus123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly decided to stick with the zip fetcher as it keeps the hashes consistent between command line with nix-hash and using the package. I’ve also made this change on my local overlays, not too sure why it’s held back so long.
