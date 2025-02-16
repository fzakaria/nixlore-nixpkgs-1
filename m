From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2024.09.05 -> 2025.03.25
Date: Sun, 16 Feb 2025 17:27:13 +0000
Message-ID: <374917.c2661535827@nixpkgs.nixlore.dev>
In-Reply-To: <374917@nixpkgs.nixlore.dev>
References: <374917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374917#issuecomment-2661535827
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, both should be in PATH, but the binaries should be renamed from `z3` to `z3-4.8.5` and `z3-4.13.3`.

(this is what https://github.com/FStarLang/FStar/blob/1daf4671907ac7962f786abb14e8ad15b721a03e/.nix/z3.nix#L15 does)
