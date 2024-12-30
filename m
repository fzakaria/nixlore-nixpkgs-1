From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNimPackage: explicitly-recursive attrsets aren't passed the actual derivation
Date: Mon, 30 Dec 2024 13:56:46 +0000
Message-ID: <364302.c2565517967@nixpkgs.nixlore.dev>
In-Reply-To: <364302@nixpkgs.nixlore.dev>
References: <364302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364302#issuecomment-2565517967
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaah, thanks @ehmry.  I was somehow expecting `final` to directly be the drv.
