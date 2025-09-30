From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inetutils
Date: Tue, 30 Sep 2025 05:29:44 +0000
Message-ID: <423347.c3350035219@nixpkgs.nixlore.dev>
In-Reply-To: <423347@nixpkgs.nixlore.dev>
References: <423347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423347#issuecomment-3350035219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra now reproduced this repeatedly here:
https://hydra.nixos.org/build/307976056#tabs-buildsteps
though on aarch64-linux only.
/cc PR #444862 + maintainer: @matthewbauer
