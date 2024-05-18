From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: try to fix parallel build failures
Date: Sat, 18 May 2024 18:03:47 +0000
Message-ID: <311988.c2118903596@nixpkgs.nixlore.dev>
In-Reply-To: <311988@nixpkgs.nixlore.dev>
References: <311988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311988#issuecomment-2118903596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I didn't mess up something, this (i686) build used the patches and failed apparently in the same way again:
https://hydra.nixos.org/build/260133082
