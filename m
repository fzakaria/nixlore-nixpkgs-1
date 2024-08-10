From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-desktop: 5.2.3 -> 5.3.2
Date: Sat, 10 Aug 2024 11:24:21 +0000
Message-ID: <331396.c2281146457@nixpkgs.nixlore.dev>
In-Reply-To: <331396@nixpkgs.nixlore.dev>
References: <331396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331396#issuecomment-2281146457
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to build from nixos 24.05 with specific `telegram-desktop` pr branch. Didn't have issue for general use, not sure about calling feature etc. 

Additionally, overriding for materialgram(#321531, with version 5.3.0.1) failed for patching, `patches = []` currently fixes now.
