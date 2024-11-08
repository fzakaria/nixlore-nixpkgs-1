From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minver: bump to 2.3.17
Date: Fri, 08 Nov 2024 22:58:55 +0000
Message-ID: <354586.c2465874823@nixpkgs.nixlore.dev>
In-Reply-To: <354586@nixpkgs.nixlore.dev>
References: <354586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354586#issuecomment-2465874823
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hacky alternative that probably breaks other things: Wrap `/bin/nix` to print a deprecation warning to stderr before executing the actual Nix binary.
