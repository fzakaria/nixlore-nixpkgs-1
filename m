From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Mon, 13 Oct 2025 10:37:08 +0000
Message-ID: <349624.c3396898341@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#issuecomment-3396898341
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of https://github.com/NixOS/nixpkgs/pull/449945 which looks more correct :)

@yellowhat you can just run a given test with nix-build nixpkgs -A nixosTest.foo in that shell.
