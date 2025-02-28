From: "mantvis" <mantvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto: rendering to pdf with xelatex (default) fails because libfontconfig.so.1 and libfreetype.so.6 libraries are not found
Date: Fri, 28 Feb 2025 06:08:38 +0000
Message-ID: <385330.c2689811562@nixpkgs.nixlore.dev>
In-Reply-To: <385330@nixpkgs.nixlore.dev>
References: <385330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385330#issuecomment-2689811562
X-GitHub-Login: mantvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does the non-nix version of quarto do when it doesn't detect LaTex?

not 100% sure, but trying to render on NixOS with only quarto installed it fails and offers to run `quarto install tinytex`, which of course fails.

> `nix-shell -p pkgs.quarto pkgs.texliveSmall`

- works on another machine with 24.11 NixOS
- doesn't work on my nixos-unstable. May be I mucked up my system somehow.

> Your question may be more, why isn't nix including a distribution of LaTex with quarto by default? It's something we could consider, however it feels like a lot to include by default when it's not strictly necessary.

Good question. On one hand yes - it's not strictly necessary. On the other - I have wasted hours (I'm a noob) trying to troubleshoot this because I assumed that installing packages in NixOS takes care of dependencies.
Maybe a short wiki article on how to set up quarto on nix would help? That would be really helpful.
