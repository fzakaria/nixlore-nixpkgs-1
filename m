From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texmath
Date: Thu, 23 Jan 2025 12:22:57 +0000
Message-ID: <375884.c2609674769@nixpkgs.nixlore.dev>
In-Reply-To: <375884@nixpkgs.nixlore.dev>
References: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884#issuecomment-2609674769
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.1.7 is also available in unstable, but I think the problem may be here: 

https://github.com/NixOS/nixpkgs/blob/0aa475546ed21629c4f5bbf90e38c846a99ec9e9/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L119

I'm not sure at all how these different packages rely on one another, but the dependency on typst-symbols comes from texmath via pandoc (and in turn quarto) I think.
