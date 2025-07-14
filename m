From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: can't monitor Intel GPU usage
Date: Mon, 14 Jul 2025 10:32:06 +0000
Message-ID: <424986.c3068873462@nixpkgs.nixlore.dev>
In-Reply-To: <424986@nixpkgs.nixlore.dev>
References: <424986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424986#issuecomment-3068873462
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's [not possible with nix](https://github.com/NixOS/nix/issues/5327). Use security.wrappers instead on NixOS.
