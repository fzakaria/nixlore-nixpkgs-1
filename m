From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-boot: remove secure-boot test & add JulienMalka to tests' codeowners
Date: Sat, 02 Mar 2024 23:10:51 +0000
Message-ID: <292900.c1974936457@nixpkgs.nixlore.dev>
In-Reply-To: <292900@nixpkgs.nixlore.dev>
References: <292900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292900#issuecomment-1974936457
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Realistically, such a test also belongs in the qemu-vm-* test suite because we really only test whether the qemu module itself can do secure boot and not any of the ways we actually use systemd-boot in NixOS.

We should maybe move it then.
