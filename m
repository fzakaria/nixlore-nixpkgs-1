From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 12 Mar 2025 17:51:35 +0000
Message-ID: <384099.c2718668732@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2718668732
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Mic92: Do you want packages that link against a specific version to use `nixVersions.nix_x_y`?
> 
> I believe this is what @Ericson2314 is suggesting, which seems to me like a bad idea for a couple reasons:

Agreed. I usually ping downstream maintainers on nix upgrades. I think pinning specific nix versions should the the exception rather than the norm (i.e. if a build cannot be fixed timely). We don't this for any other language (go, python, rust...)
