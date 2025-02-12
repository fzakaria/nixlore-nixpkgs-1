From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] haskell.compiler: drop unnecessary Sphinx patch for GHC >= 9.8
Date: Wed, 12 Feb 2025 15:29:25 +0000
Message-ID: <381479.c2654061736@nixpkgs.nixlore.dev>
In-Reply-To: <381479@nixpkgs.nixlore.dev>
References: <381479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381479#issuecomment-2654061736
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The rebuild isn't huge, but this should be bundled with a stdenv rebuild since it'll cause a set rebuild on `haskell-updates` (GHC 9.8). Can this go to staging-next or is it better to wait for the next iteration (it isn't urgent).
