From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Mon, 08 Jul 2024 02:59:43 +0000
Message-ID: <325175.c2212886436@nixpkgs.nixlore.dev>
In-Reply-To: <325175@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#issuecomment-2212886436
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, `firefox.stdenv.cc.bintools` is resulting in a different value that is causing a rebuild.
