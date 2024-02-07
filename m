From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart` is not reproducible
Date: Wed, 07 Feb 2024 23:42:44 +0000
Message-ID: <286969.c1933122722@nixpkgs.nixlore.dev>
In-Reply-To: <286969@nixpkgs.nixlore.dev>
References: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969#issuecomment-1933122722
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `nix-build --check` on a derivation that produces an image with your patch, It's still not reproducible. It'd be worthwhile to investigate this further but I don't currently have the time to do it.
