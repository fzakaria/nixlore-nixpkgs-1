From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Emacs_Magit_doesn=E2=80=99t_work_on_23.11?=
Date: Tue, 05 Dec 2023 12:44:21 +0000
Message-ID: <272019.c1840724061@nixpkgs.nixlore.dev>
In-Reply-To: <272019@nixpkgs.nixlore.dev>
References: <272019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272019#issuecomment-1840724061
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't repro this using

    nix-shell -p 'emacs.pkgs.withPackages (ep: [ ep.magit ])' -I nixpkgs=flake:github:NixOS/nixpkgs/nixos-23.11

and then running emacs via

    emacs -Q

on aarch64-darwin.
