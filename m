From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Wed, 18 Sep 2024 23:00:44 +0000
Message-ID: <342894.c2359596618@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359596618
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a double-check, also build `python3Packages.pymupdf` after the bump. I could get `mupdf` to build then encounter compilation issues when pymupdf tried to build the parent.
