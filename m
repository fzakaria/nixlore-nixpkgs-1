From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: Use ARM runners
Date: Sat, 10 May 2025 19:07:28 +0000
Message-ID: <405943.c2869115401@nixpkgs.nixlore.dev>
In-Reply-To: <405943@nixpkgs.nixlore.dev>
References: <405943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405943#issuecomment-2869115401
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-lib-tests currently fails on the ARM runner building Nix 2.3 (it does work locally for me, though... odd)

Probably just something with the GHA environment, tbh. I wonder if the same occurs with latest Nix within the GHA ARM runners? My money would be on them failing as well.
