From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: fix cffi version
Date: Sat, 13 Apr 2024 23:27:31 +0000
Message-ID: <286980.c2053796170@nixpkgs.nixlore.dev>
In-Reply-To: <286980@nixpkgs.nixlore.dev>
References: <286980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286980#issuecomment-2053796170
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python311Packages.mip
- python311Packages.mip.dist
- python312Packages.mip
- python312Packages.mip.dist

fixes https://hydra.nixos.org/build/254927191 and https://hydra.nixos.org/build/254885985
