From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixosTests: no aliases allowed
Date: Fri, 24 Jan 2025 22:46:17 +0000
Message-ID: <370075.c2613538402@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075#issuecomment-2613538402
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll go looking for the line that brings in pkgs, but if you see it, please let me know.

I'm pretty sure it's the `pkgs` import in `kernel-generic.nix` itself when doing `nix-build nixos/tests/kernel-generic.nix`.
For `nixosTests` it's probably the `pkgs` passed into `all-tests.nix` AFAIU.
