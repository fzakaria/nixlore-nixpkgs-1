From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] canon-cups-ufr2: fix color printing issues
Date: Sun, 10 Nov 2024 21:15:04 +0000
Message-ID: <332213.c2466920525@nixpkgs.nixlore.dev>
In-Reply-To: <332213@nixpkgs.nixlore.dev>
References: <332213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332213#issuecomment-2466920525
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All looking good now, except that the package was migrated to pkgs/by-name in the meantime: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/canon-cups-ufr2/package.nix

I'm sorry that this has been dragging on for so long, but you'll have to rebase one more time :(
