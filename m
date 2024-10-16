From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] desed: 1.2.1 -> 1.2.2
Date: Wed, 16 Oct 2024 16:49:47 +0000
Message-ID: <348746.c2417386232@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746#issuecomment-2417386232
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh but we are getting some hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/k0k7fz3wzc0hhrsvxw754g9ngd1nr0zg-source.drv':
         specified: sha256-k844tZgZmT1Sx2GNf8nb8HBnMzS59GS+MgU37KoKQaU=
            got:    sha256-aKkOs8IhnHjoJkXq9ryGn9fN0AmZyVTHbD/Vano+Erw=
```
