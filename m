From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: no window decoration in Gnome on non NixOS
Date: Wed, 02 Oct 2024 22:28:11 +0000
Message-ID: <345644.c2389795247@nixpkgs.nixlore.dev>
In-Reply-To: <345644@nixpkgs.nixlore.dev>
References: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644#issuecomment-2389795247
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick update, I've been trying different versions from here:
https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=chatterino2

Turns out that version 2.4.6 works as expected, with window decoration and everything
```shell
nix-shell -p chatterino2 -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e89cf1c932006531f454de7d652163a9a5c86668.tar.gz
```
while the latest version doesn't
```shell
nix-shell -p chatterino2 -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/05bbf675397d5366259409139039af8077d695ce.tar.gz
```
here's another side to side comparison. version 2.4.6 (left) and the latest version 2.5.1 (right), now both from nixpkgs.
![image](https://github.com/user-attachments/assets/7e72c8c9-c4b3-4807-a9b1-d04a1616366c)
