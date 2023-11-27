From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Mon, 27 Nov 2023 20:15:38 +0000
Message-ID: <267548.c1828516490@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1828516490
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azahi Is it a typo?

No, it's not. This is how I got this derivation:

```nix
pkgs.emacs29.pkgs.withPackages (p: with p; [emacsql mu4e vterm])
```
