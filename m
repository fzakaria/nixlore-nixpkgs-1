From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewalld broken due to nftables
Date: Thu, 07 Mar 2024 07:40:37 +0000
Message-ID: <293778.c1982769940@nixpkgs.nixlore.dev>
In-Reply-To: <293778@nixpkgs.nixlore.dev>
References: <293778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293778#issuecomment-1982769940
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to completely rebuild system?
```
  sudo nixos-rebuild boot -I nixpkgs=/.../nixpkgs
```
I don't know any other simpler variants.
