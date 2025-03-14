From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped-2.4.2
Date: Fri, 14 Mar 2025 20:30:38 +0000
Message-ID: <389902.c2725687352@nixpkgs.nixlore.dev>
In-Reply-To: <389902@nixpkgs.nixlore.dev>
References: <389902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389902#issuecomment-2725687352
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

This [was building](https://hydra.nixos.org/build/291136375), but [started failing](https://hydra.nixos.org/build/291771269) in Hydra during the last staging cycle, so it's probably a Rust 1.85 breakage. Working on a PR now
