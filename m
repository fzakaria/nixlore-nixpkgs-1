From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Mon, 12 May 2025 19:56:04 +0000
Message-ID: <399014.c2873814929@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2873814929
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess this is ARM specific? I tried `nix build -v -L --show-trace .#util-linux` and it succeeded. Example binaries from the `-bin` output worked as well. I'll try `nix build -v -L --show-trace .#pkgsCross.aarch64-multiplatform.util-linux` (hoping this the correct thing to do` and see if I can find the failure.
