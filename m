From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `everest-mons`: Missing dependency
Date: Thu, 15 Aug 2024 21:12:21 +0000
Message-ID: <334434.c2292268551@nixpkgs.nixlore.dev>
In-Reply-To: <334434@nixpkgs.nixlore.dev>
References: <334434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334434#issuecomment-2292268551
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the user already has nix-ld installed, simply adding libicu to `NIX_LD_LIBRARY_PATH` should work. However, this requires nix-ld anyway, so it cannot be considered a good solution.
