From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.pkgs.context: broken in various ways, includes non-free material
Date: Sat, 06 Apr 2024 13:19:18 +0000
Message-ID: <298355.c2041080314@nixpkgs.nixlore.dev>
In-Reply-To: <298355@nixpkgs.nixlore.dev>
References: <298355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298355#issuecomment-2041080314
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all good now:
- I reverted LTMX to the correct binaries, which fixes all ConTeXt issues
- `tests.texlive.context` now checks that the PDF is created, just in case this happens again
- the packages distributed by TeX Live are already stripped of the non-free stuff so we don't have license issues
