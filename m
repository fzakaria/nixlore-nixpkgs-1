From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal
Date: Mon, 19 Aug 2024 00:27:32 +0000
Message-ID: <335612.c2295459166@nixpkgs.nixlore.dev>
In-Reply-To: <335612@nixpkgs.nixlore.dev>
References: <335612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335612#issuecomment-2295459166
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/proc/cmdline` is the command line passed to your kernel, so... check kernel config?
The "file" is world-readable for me though.
