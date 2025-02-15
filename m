From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Sat, 15 Feb 2025 20:56:20 +0000
Message-ID: <378980.r2619493394@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#pullrequestreview-2619493394
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. Thank you for contributing.

When you are done with your changes, the changes need reformatting using the nixpkgs formatter. From the failed CI action: 
```shellSession
pkgs/by-name/ex/exiled-exchange-2/package.nix: not formatted
Some new/changed Nix files are not properly formatted
Please format them using the Nixpkgs-specific `nixfmt` by going to the Nixpkgs root directory, running `nix-shell`, then:

nixfmt 'pkgs/by-name/ex/exiled-exchange-2/package.nix'

Make sure your branch is up to date with master; rebase if not.
If you're having trouble, please ping @NixOS/nix-formatting
```
