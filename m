From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Nvidia: Cant use GPU in a X session
Date: Fri, 17 Jan 2025 05:01:47 +0000
Message-ID: <374387.c2597439526@nixpkgs.nixlore.dev>
In-Reply-To: <374387@nixpkgs.nixlore.dev>
References: <374387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374387#issuecomment-2597439526
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to rule out issues with the PCI ids as well, can you run the following and share output?

```sh
nix --experimental-features "flakes nix-command" run github:eclairevoyant/pcids
```
