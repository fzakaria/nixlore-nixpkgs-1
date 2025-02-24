From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytaglib: update taglib
Date: Mon, 24 Feb 2025 22:02:12 +0000
Message-ID: <384003.c2679755909@nixpkgs.nixlore.dev>
In-Reply-To: <384003@nixpkgs.nixlore.dev>
References: <384003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384003#issuecomment-2679755909
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 it seems while you were working on the taglib update, pytaglib was updated to 3.0.0 in 84d8c43d9fd76e4e8d86fa9921c37c69855842dc (https://github.com/NixOS/nixpkgs/pull/375144)  so it now depends on the new taglib version (2.0.2 instead of 1.13.1). Can confirm it builds locally.
