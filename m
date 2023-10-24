From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Tue, 24 Oct 2023 07:57:33 +0000
Message-ID: <262724.c1776710638@nixpkgs.nixlore.dev>
In-Reply-To: <262724@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#issuecomment-1776710638
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, don't add channel blockers without maintainers:
```
$ nix eval -f. nixosTests.nixos-rebuild-specialisations.meta.maintainers
[ ]
```
