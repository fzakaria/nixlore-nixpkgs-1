From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord withVencord override not working
Date: Sun, 09 Jun 2024 19:30:45 +0000
Message-ID: <318608.c2156751243@nixpkgs.nixlore.dev>
In-Reply-To: <318608@nixpkgs.nixlore.dev>
References: <318608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318608#issuecomment-2156751243
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know I've set up right the unstable in my flake:
```nix
inputs = {
  nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
}
```
