From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Tue, 24 Oct 2023 09:57:12 +0000
Message-ID: <262724.c1776895388@nixpkgs.nixlore.dev>
In-Reply-To: <262724@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#issuecomment-1776895388
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra says it's OK: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.nixos-rebuild-specialisations.x86_64-linux

Interestingly this one does not have `nixos-disk-image` in it's build dependencies: https://hydra.nixos.org/build/239318925#tabs-build-deps

While `install-bootloader` does: https://hydra.nixos.org/build/239312800#tabs-build-deps
