From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 16:54:42 +0000
Message-ID: <292496.c1973538740@nixpkgs.nixlore.dev>
In-Reply-To: <292496@nixpkgs.nixlore.dev>
References: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496#issuecomment-1973538740
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this same issue where emacs can't find rust tree-sitter. 
I even added the following to home-manager
```
programs.emacs = {
      enable = true;
      package = pkgs.emacs29-pgtk;
      extraPackages = epkgs: with epkgs; [ tsc tree-sitter-langs tree-sitter ];
 };
```
