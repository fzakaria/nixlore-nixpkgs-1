From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Mon, 23 Oct 2023 00:31:17 +0000
Message-ID: <262565.c1774251263@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1774251263
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> standardises the description

Not important to me, but we could keep that. How about this?
```nix
mkEnableOption { what = "the combobulation service"; description = "See <link>"; }
```
