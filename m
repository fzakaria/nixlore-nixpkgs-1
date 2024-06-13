From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Thu, 13 Jun 2024 12:06:22 +0000
Message-ID: <318175.c2165467126@nixpkgs.nixlore.dev>
In-Reply-To: <318175@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#issuecomment-2165467126
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the release notes.

> It's in the PR template, not sure if that's documented elsewhere

Thanks, i did not notice that change

---

This is a breaking change for all amdgpu consumers of nixos-hardware, since they need to adapt their config to append `.enable`. After thinking about it for a while I'm skewing towards renaming the the `hardware.amdgpu.amdvlk` option in this PR to avoid the collision or even reverting it. I'll open a third PR to that end and let you decide which ones to merge and close. EDIT: https://github.com/NixOS/nixpkgs/pull/319555

This would've been way simpler if nixos-hardware was versioned like home-manager is.
