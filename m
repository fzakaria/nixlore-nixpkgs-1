From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 552 -> 553
Date: Fri, 24 Nov 2023 21:26:31 +0000
Message-ID: <269336.c1826093532@nixpkgs.nixlore.dev>
In-Reply-To: <269336@nixpkgs.nixlore.dev>
References: <269336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269336#issuecomment-1826093532
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269336` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- hydrus
- hydrus.doc

Runs fine, LGTM. The darwin breakages are due to pyqt6 not building on darwin, which is [already a problem on 23.11](https://hydra.nixos.org/build/241938014)
