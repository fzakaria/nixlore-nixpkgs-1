From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: mark as broken
Date: Mon, 16 Sep 2024 05:48:47 +0000
Message-ID: <342076.c2352060261@nixpkgs.nixlore.dev>
In-Reply-To: <342076@nixpkgs.nixlore.dev>
References: <342076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342076#issuecomment-2352060261
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `meta.broken` here should be on `mupdf` derivation and for `broken = enablePython`. PyMuPDF is broken for other reasons on other platforms (and the MuPDF derivation now does wrong things wrt SONAME handling among other things and kinda works by accident right now), but at least for x86_64-linux PyMuPDF is not broken except that MuPDF was broken by swig4

Thanks @lilyinstarlight for the heads up. Fixed in #342213.
