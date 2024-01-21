From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` build failure on x86_64-linux as of `921fb331`
Date: Sun, 21 Jan 2024 23:59:36 +0000
Message-ID: <281656.c1902811287@nixpkgs.nixlore.dev>
In-Reply-To: <281656@nixpkgs.nixlore.dev>
References: <281656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281656#issuecomment-1902811287
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, in fact, clmagma already sets `-DADD_`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/clmagma/default.nix
