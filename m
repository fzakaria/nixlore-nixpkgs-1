From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: convert to RFC42-style settings
Date: Wed, 11 Jun 2025 22:51:48 +0000
Message-ID: <415326.c2964484445@nixpkgs.nixlore.dev>
In-Reply-To: <415326@nixpkgs.nixlore.dev>
References: <415326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415326#issuecomment-2964484445
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, we should add in a `removedOptionsModule` for the old options such that users will be pointed to the new config options scheme.
> 
> Otherwise LGTM

Done, I will test it out locally and then squash the fixup into the main commit.
