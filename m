From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.10.0 -> 0.10.2
Date: Wed, 19 Feb 2025 23:44:39 +0000
Message-ID: <379553.c2670026484@nixpkgs.nixlore.dev>
In-Reply-To: <379553@nixpkgs.nixlore.dev>
References: <379553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379553#issuecomment-2670026484
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might need a patch to get `VIZ=1` to work? since it looks for assets relative to `tinygrad/viz/` which I'm not sure are installed to the output.
