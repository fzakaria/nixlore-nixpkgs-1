From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdfposter: drop dependency on pypdf2
Date: Sat, 04 Jan 2025 17:00:32 +0000
Message-ID: <370757.c2571355853@nixpkgs.nixlore.dev>
In-Reply-To: <370757@nixpkgs.nixlore.dev>
References: <370757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370757#issuecomment-2571355853
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried splitting up a PDF, it produced only empty pages with this patch. It works fine on `nixpkgs/master` with the same PDF.
