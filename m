From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.path
Date: Mon, 27 Nov 2023 17:47:50 +0000
Message-ID: <270292.c1828330114@nixpkgs.nixlore.dev>
In-Reply-To: <270292@nixpkgs.nixlore.dev>
References: <270292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270292#issuecomment-1828330114
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It refers to a source tree similar to the Nixpkgs repo, but the details are not obvious and may be subject to change, especially for the flake, because the following behavior is bad, and it's unclear to me how Nix's own behavior may change or perhaps improve this.

```
nix-repl> legacyPackages.x86_64-linux.path
/nix/store/rqg5d8bp8sngmhbd523dx148f8w5lfry-source

nix-repl> "${legacyPackages.x86_64-linux.path}"
"/nix/store/575lkkq24zhi5rsha0mypzdwx07039vf-rqg5d8bp8sngmhbd523dx148f8w5lfry-source"

```
