From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Fri, 22 Dec 2023 23:26:10 +0000
Message-ID: <276106.c1868127641@nixpkgs.nixlore.dev>
In-Reply-To: <276106@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#issuecomment-1868127641
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to update the test, use this to run it: `nix-build nixos/tests/pam/pam-u2f.nix`

Looks like that's the only usage of this module in nixos though, so the rest should be good.
