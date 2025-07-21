From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages.vscoq-language-server: exists in 24.11 but not in unstable?
Date: Mon, 21 Jul 2025 07:47:07 +0000
Message-ID: <391410.c3095616024@nixpkgs.nixlore.dev>
In-Reply-To: <391410@nixpkgs.nixlore.dev>
References: <391410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391410#issuecomment-3095616024
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this issue is resolved now. These LSP packages are available in default `coqPackages` (i.e., for Rocq 9.0). For future reference, if you want predictability when updating your nixpkgs, don't use the default `coqPackages` / `rocqPackages`, but a specific version of it instead (e.g., `coqPackages_9_0`).
