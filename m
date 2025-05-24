From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sat, 24 May 2025 14:28:39 +0000
Message-ID: <410056.c2906861975@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#issuecomment-2906861975
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final goal is to provide cross compilation stdenv's which align with the pattern as described in https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701. These are purely the stdenv so eval will be smaller than bootstrapping another nixpkgs instance. As for `pkgsCross`, after this PR merges we will move everything off it it and move it to variants.
