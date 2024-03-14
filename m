From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update pkgs/build-support/coq/default.nix to match new best practices
Date: Thu, 14 Mar 2024 15:33:12 +0000
Message-ID: <294372.c1997736235@nixpkgs.nixlore.dev>
In-Reply-To: <294372@nixpkgs.nixlore.dev>
References: <294372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294372#issuecomment-1997736235
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the extensions to `lib` could be useful beyond this context, but we got some backlash when proposing them more widely (#113661). In the end, since there was not enough support to add them globally, they stayed where they currently are, since for managing `coqPackages` we couldn't live without them (see https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859567880).
