From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.25.3 -> 1.26.1; python3Packages.pymupdf: 1.25.2 -> 1.26.0
Date: Fri, 06 Jun 2025 16:07:02 +0000
Message-ID: <410552.c2949753994@nixpkgs.nixlore.dev>
In-Reply-To: <410552@nixpkgs.nixlore.dev>
References: <410552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410552#issuecomment-2949753994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 do you have a Darwin box to take a look?

Looks like
1. Can't find `openjpeg.h`
2. Can't find the tesseract library, which appears on macOS to be required now.

I likely won't be able to dig in any further today.
