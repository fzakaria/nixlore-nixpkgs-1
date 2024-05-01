From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.numba-scipy: 0.3.1 -> 0.4.0
Date: Wed, 01 May 2024 23:56:33 +0000
Message-ID: <303852.c2089307974@nixpkgs.nixlore.dev>
In-Reply-To: <303852@nixpkgs.nixlore.dev>
References: <303852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303852#issuecomment-2089307974
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 303852` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python312Packages.aeppl
- python312Packages.aeppl.dist
- python312Packages.aesara
- python312Packages.aesara.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist

  8 packages built:

- python311Packages.numba-scipy
- python311Packages.numba-scipy.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python312Packages.numba-scipy
- python312Packages.numba-scipy.dist

now i'm fairly confident the numba-scipy bump is good
