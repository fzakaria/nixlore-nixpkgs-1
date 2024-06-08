From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Sat, 08 Jun 2024 19:59:10 +0000
Message-ID: <315310.c2156157062@nixpkgs.nixlore.dev>
In-Reply-To: <315310@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#issuecomment-2156157062
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi this breaks your cursor theme unless you update


```nix
...
 home.file.".icons/default".source = "${pkgs.catppuccin-cursors.mochaDark}/share/icons/Catppuccin-Mocha-Dark-Cursors";
...
````
To
```nix
...
 home.file.".icons/default".source = "${pkgs.catppuccin-cursors.mochaDark}/share/icons/catppuccin-mocha-dark-cursors";
...
````
Notice it is lower case now
