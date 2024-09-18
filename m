From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Wed, 18 Sep 2024 23:32:09 +0000
Message-ID: <342894.c2359624792@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359624792
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs some more changes (e.g. `pymupdf` bump, and actually it turns out that the FreeGLUT fork is required). The `libclang` error there looks like what I fixed in 6e0421e551ac153e31014b294f6f03939071135a; odd if it’s still happening.
