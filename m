From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: missing service
Date: Tue, 26 Dec 2023 20:10:05 +0000
Message-ID: <276910.c1869750426@nixpkgs.nixlore.dev>
In-Reply-To: <276910@nixpkgs.nixlore.dev>
References: <276910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276910#issuecomment-1869750426
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`1. install teamviewer`
Can you give insights how you "installed" it? 
When I was using TeamViewer some weeks ago with the respective [module](https://search.nixos.org/options?channel=23.11&show=services.teamviewer.enable&from=0&size=50&sort=relevance&type=packages&query=services.teamviewer.enable) enabled, it was working fine.

Edit: I saw that I wrote "nix-shell and Home-Manager" installation, so you need to use the module I mentioned in the link, because it is doing the setups that you are missing.
