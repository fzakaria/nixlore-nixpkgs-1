From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{ffmpeg-light,opencv{,-extra}}: remove overrides
Date: Thu, 22 Aug 2024 14:07:12 +0000
Message-ID: <336110.c2304766233@nixpkgs.nixlore.dev>
In-Reply-To: <336110@nixpkgs.nixlore.dev>
References: <336110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336110#issuecomment-2304766233
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve removed the patch. FWIW I’d also be happy to just comment out the parts that might want restoring at a later date with different versions. (But `cabal2nix` would need patching anyway, and I’ve pinged the Nixpkgs‐committer author of the `opencv` PR here.)
