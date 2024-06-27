From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.4.0 -> 5.5.1
Date: Thu, 27 Jun 2024 21:18:53 +0000
Message-ID: <322907.c2195681486@nixpkgs.nixlore.dev>
In-Reply-To: <322907@nixpkgs.nixlore.dev>
References: <322907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322907#issuecomment-2195681486
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322907` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- gen-oath-safe
- yubikey-manager
- yubikey-manager.dist

I see `yubikey-manager-qt` `meta.platforms` is `platforms.linux`, so it's not run on my `aarch64-darwin` machine.
