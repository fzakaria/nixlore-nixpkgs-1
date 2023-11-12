From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor: 0.4.8.7 -> 0.4.8.9
Date: Sun, 12 Nov 2023 10:16:21 +0000
Message-ID: <266934.c1807081138@nixpkgs.nixlore.dev>
In-Reply-To: <266934@nixpkgs.nixlore.dev>
References: <266934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266934#issuecomment-1807081138
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed one more commit 5aa01c8fe5e834c1a3f42509587001c6500d0619 which enables GPL build that brings in Proof of Work defense for onion services.

For more details see https://gitlab.torproject.org/tpo/onion-services/onion-support/-/wikis/Documentation/PoW-FAQ#compiling-c-tor-with-the-pow-defense
