From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Mon, 19 May 2025 15:17:54 +0000
Message-ID: <383648.c2891415307@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2891415307
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting hash mismatch on aarch64-darwin

```
error: hash mismatch in fixed-output derivation '/nix/store/7s1kc5y5z2zzq32blampm0pyrjqb79bq-openvscode-server-node-modules.drv':
         specified: sha256-nNr5vizZ8UwE0B08hDvLBLZYAfCA/5eSTOrqunfA574=
            got:    sha256-tb8f8l+vRsRw3yfoeLilPRJWBGqms8LsmNPBjJdqEEU=
error: 1 dependencies of derivation '/nix/store/7f2pi1bz9jfwi5vxpfb8ssbrp8c57530-openvscode-server-1.99.3.drv' failed to build
```
