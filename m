From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Sat, 16 Dec 2023 19:27:25 +0000
Message-ID: <274129.c1858912707@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1858912707
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shebang issue is a problem that I've yet to solve should the "fix" proceed by un-removing the patch section, using [this branch](https://github.com/4JX/nixpkgs/tree/gtk4-ding68) for testing. 

I need to toy around with [`wrapGApp`](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks) as I've not used it before, as I cannot rule whether the wrapper itself might be broken or if maybe something else is going on, given that the only other extension to use that *still* [manually fixes](https://github.com/NixOS/nixpkgs/blob/3dc5eca5a829937d3aca3484f41d6344d65c18ee/pkgs/desktops/gnome/extensions/extensionOverrides.nix#L52) the `gjs` paths beforehand.


cc @piegamesde, can you explain were the changes meant to do?
