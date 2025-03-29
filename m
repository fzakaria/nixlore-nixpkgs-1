From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] lakectl: init at 1.53.0
Date: Sat, 29 Mar 2025 16:42:56 +0000
Message-ID: <393887.c2763690203@nixpkgs.nixlore.dev>
In-Reply-To: <393887@nixpkgs.nixlore.dev>
References: <393887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393887#issuecomment-2763690203
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @GaetanLepage !

> Either backport the PRs that are needed to have this working in the stable branch (it has been done for buildRustPackage) or change this code to use rec instead.

I changed this code to use `rec`, however I tried to push (force) directly to this branch, I wasn't able to do that, I believe I can't force push directly to nix branches, so I will close this then and create a separate PR request based on this branch. I would assume it's okay.
