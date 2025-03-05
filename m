From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 05 Mar 2025 13:16:53 +0000
Message-ID: <387173.c2700904498@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2700904498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.docker-tools-nix-shell

@commiterate Could you add a test case in `nixos/tests/docker-tools-nix-shell.nix` for the behavior you depend on?

cc author @infinisil for review
