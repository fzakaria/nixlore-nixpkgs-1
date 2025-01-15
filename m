From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix urllib.parse module
Date: Wed, 15 Jan 2025 13:42:07 +0000
Message-ID: <372604.c2592891235@nixpkgs.nixlore.dev>
In-Reply-To: <372604@nixpkgs.nixlore.dev>
References: <372604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372604#issuecomment-2592891235
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash-mismatch for the patch:
```
error: hash mismatch in fixed-output derivation '/nix/store/brx3x26n6zh0jw19l557c2hw5z13c063-urllib.patch.drv':
        likely URL: https://src.fedoraproject.org/rpms/salt/raw/1c6e7b7a88fb81902f5fcee32e04fa80713b81f8/f/urllib.patch
         specified: sha256-+asvGPv4XIoOu6aqiP5BX5k8o3eqoPNUGzLSnw1pDFo=
            got:    sha256-yldIurafduOAYpf2X0PcTQyyNjz5KKl/N7J2OTEF/c0=
```
