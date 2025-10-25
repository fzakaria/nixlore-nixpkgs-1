From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Sat, 25 Oct 2025 16:59:00 +0000
Message-ID: <355168.c3446900644@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3446900644
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From Hydra:
- last good build uses imagemagick 7.1.2-3: https://hydra.nixos.org/build/308821473#tabs-build-deps
- first bad build uses imagemagick 7.1.2-5: https://hydra.nixos.org/build/309263493#tabs-build-deps

Note: imagemagick 7.1.2-4 seems to have been retracted (https://hydra.nixos.org/build/309253908#tabs-summary).

This hints at some incompatibility with the libs or a regression in there.

Reported to gscan2pdf: https://sourceforge.net/p/gscan2pdf/bugs/438/
