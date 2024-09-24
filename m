From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/tools: only enable tools if nix is enabled
Date: Tue, 24 Sep 2024 09:26:42 +0000
Message-ID: <344132.c2370751782@nixpkgs.nixlore.dev>
In-Reply-To: <344132@nixpkgs.nixlore.dev>
References: <344132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344132#issuecomment-2370751782
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This restores the old behavior of being able to remove everything nix-related with just `nix.enable = false`.

Maybe we can add a check to ensure that (but unsure of how)
