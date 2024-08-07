From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkbin: Update license to unfreeRedistributableFirmware
Date: Wed, 07 Aug 2024 03:58:49 +0000
Message-ID: <332871.c2272567601@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871#issuecomment-2272567601
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the repository [license](https://github.com/rockchip-linux/rkbin/blob/b4558da0860ca48bf1a571dd33ccba580b9abe23/LICENSE)

> Rockchip hereby grants to you a non-exclusive license (a) to use, copy,
distribute the Software; (b) to modify any source code as part of Software(if
any) and sublicense, distribute such modifications.
Except as expressively authorized by Rockchip in writing, you may NOT:
(a) decompile, reverse-engineer, dissemble, or attempt to derive any source
code from the Software;
(b) remove or obscure any copyright, patent, or trademark statement or notices
contained in the Software.


**I am not a lawyer** but this reads as, "_As long as you don't reverse engineer and remove any copyrights, feel free to distribute it_." I need an actual second opinion.

For good measure, can you modify the `installPhase` to copy the `LICENSE` to `$out/doc/LICENSE`? That way, we're not circumventing any license inclusion clause (if any is implied).
