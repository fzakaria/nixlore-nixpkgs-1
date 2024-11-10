From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDENetwork-Filesharing does not work as expected, share tab added but never loads
Date: Sun, 10 Nov 2024 16:50:18 +0000
Message-ID: <355008.c2466805751@nixpkgs.nixlore.dev>
In-Reply-To: <355008@nixpkgs.nixlore.dev>
References: <355008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355008#issuecomment-2466805751
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Searching for samba](https://search.nixos.org/packages?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=samba) shows both **samba** and **samba4Full** (with the latter having a slightly larger package list) but the "source" link for both goes to https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/servers/samba/4.x.nix#L256 so i don't know how to further evaluate (nor do i know, clearly, how they get into the package listing with a set of dependencies!).  cc @aneeshusa
