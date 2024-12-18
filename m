From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager allow disabling default plugins
Date: Wed, 18 Dec 2024 08:26:07 +0000
Message-ID: <365713.c2550667442@nixpkgs.nixlore.dev>
In-Reply-To: <365713@nixpkgs.nixlore.dev>
References: <365713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365713#issuecomment-2550667442
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Tl;dr: if you want to disable NetworkManager's default plugins, do this:

```nix
{
  networking.networkmanager.plugins = lib.mkForce [ ];
}
```
