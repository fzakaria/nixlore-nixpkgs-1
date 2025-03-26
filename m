From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Wed, 26 Mar 2025 20:00:40 +0000
Message-ID: <386864.c2755619886@nixpkgs.nixlore.dev>
In-Reply-To: <386864@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#issuecomment-2755619886
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You did `nix-shell` (no arguments) in the nixpkgs root, right? (or used the `nixfmt-rfc-style` package?)

I did `nix-shell -p nixfmt`, then ran `nixfmt` on each of the two files... It definitely reformatted them (changes are visible here: https://github.com/NixOS/nixpkgs/compare/e94b24304eb27b342a499a2abcf46c6211cbe29f..e564476c52dc13602ce46df1347a7f8997b4953b)

Was I supposed to use `nixfmt-rfc-style` instead of `nixfmt`?
