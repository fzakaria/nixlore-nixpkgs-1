From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4: Fails to cross compile
Date: Wed, 14 May 2025 03:59:53 +0000
Message-ID: <406813.c2878584138@nixpkgs.nixlore.dev>
In-Reply-To: <406813@nixpkgs.nixlore.dev>
References: <406813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406813#issuecomment-2878584138
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar failure listed here https://github.com/NixOS/nixpkgs/issues/400479. the zint issue specifically starting here https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2875433215.

It appears that the build failure for cross-compiled is fixed on staging-next. However, this does not address the real issue that these seemingly odd dependencies have recently been introduced.
