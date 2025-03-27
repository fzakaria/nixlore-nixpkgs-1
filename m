From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.2 -> 1.11.0
Date: Thu, 27 Mar 2025 19:10:27 +0000
Message-ID: <391784.c2759144923@nixpkgs.nixlore.dev>
In-Reply-To: <391784@nixpkgs.nixlore.dev>
References: <391784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391784#issuecomment-2759144923
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing permission errors in the tests on darwin, might need `__darwinAllowLocalNetworking = true;`

EDIT: Yeah, built fine when I added that to this derivation.
