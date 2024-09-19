From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Thu, 19 Sep 2024 00:33:11 +0000
Message-ID: <342894.c2359675928@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359675928
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What seems to be happening is that `mupdf` builds just fine standalone, but build `python311Packages.pymupdf` and it builds a fresh copy of `mupdf` and signals that missing package error.
