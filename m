From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: marked as broken on Darwin/macOS
Date: Thu, 01 May 2025 09:21:53 +0000
Message-ID: <388984.c2844456854@nixpkgs.nixlore.dev>
In-Reply-To: <388984@nixpkgs.nixlore.dev>
References: <388984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388984#issuecomment-2844456854
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we have any mechanisms within Nixpkgs to attach a reason to why a package is broken, but if there is I'd be happy to add one.

A workaround could be to just add this ticket as a comment in https://github.com/NixOS/nixpkgs/blob/46e634be05ce9dc6d4db8e664515ba10b78151ae/pkgs/by-name/gh/ghostty/package.nix#L197. That file is referenced when people click on the "Source" link from a package search for "ghostty" at https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=ghostty.
