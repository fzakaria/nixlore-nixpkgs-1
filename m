From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 20:10:30 +0000
Message-ID: <332466.c2269832330@nixpkgs.nixlore.dev>
In-Reply-To: <332466@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#issuecomment-2269832330
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build for this PR:

```
nix build github:nix-community/noogle#ui --override-input nixpkgs-master github:hsjobeki/nixpkgs/doc/compressDrv
```

Both http://localhost:8000/f/pkgs/compressDrvWeb and http://localhost:8000/f/pkgs/compressDrv look great. Thanks!
