From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `pkgs.emacsPackages.nongnuDevelPackages`
Date: Thu, 07 Dec 2023 04:52:35 +0000
Message-ID: <272051.c1844401386@nixpkgs.nixlore.dev>
In-Reply-To: <272051@nixpkgs.nixlore.dev>
References: <272051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272051#issuecomment-1844401386
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider that the other two supported ELPAs have both their stable/unstable versions supported in nixpkgs: elpa/elpaDevel; melpaStable/melpa  (see [this](https://github.com/NixOS/nixpkgs/blob/c43de6b38af966bb21a137f75edba64aea8d9be5/pkgs/top-level/emacs-packages.nix#L65C1-L70C51) to quickly fact-check). 

> This feels like something that should only live in the emacs-overlay, not in Nixpkgs.

What's the reason for this feeling; why should nongnu be an exception?
