From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate nixos modules to networking.hosts
Date: Sun, 08 Jun 2025 07:35:52 +0000
Message-ID: <414780.c2953676065@nixpkgs.nixlore.dev>
In-Reply-To: <414780@nixpkgs.nixlore.dev>
References: <414780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414780#issuecomment-2953676065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.acme.http01-builtin` did break:
https://hydra.nixos.org/build/299342505

and so `nixos-unstable*` channels are blocked by that now.
