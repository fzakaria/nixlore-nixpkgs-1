From: "marcofeltmann" <marcofeltmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinygo
Date: Tue, 06 Feb 2024 21:59:29 +0000
Message-ID: <286566.c1930822840@nixpkgs.nixlore.dev>
In-Reply-To: <286566@nixpkgs.nixlore.dev>
References: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566#issuecomment-1930822840
X-GitHub-Login: marcofeltmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your enlightening insights.
I managed to achieve the same behavior via `nix-build -A tinygo` inside this repo and it feels like an issue in the Makefile.

I'll fork and fiddle on the TinyGo for this one, so it should be self-curing as far as nixpkgs is concerned.
