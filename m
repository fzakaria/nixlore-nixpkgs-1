From: "Godalin" <Godalin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fails with libgccjit.so: error invoking gcc driver
Date: Wed, 04 Dec 2024 03:56:18 +0000
Message-ID: <360412.c2516130230@nixpkgs.nixlore.dev>
In-Reply-To: <360412@nixpkgs.nixlore.dev>
References: <360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360412#issuecomment-2516130230
X-GitHub-Login: Godalin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem on MacOS:

- MacOS Version 14.6.1
- M3 processer
- Nix release 24.11
- nix-darwin 24.11
- just added the `emacs` package to home-manager
