From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: use services.fprintd.package for fprintd rule
Date: Sat, 23 Mar 2024 23:27:44 +0000
Message-ID: <298211.c2016630122@nixpkgs.nixlore.dev>
In-Reply-To: <298211@nixpkgs.nixlore.dev>
References: <298211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298211#issuecomment-2016630122
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After updating my flake, fprintd seems to fail building on the tests and Nix isn't trying to pull fprintd from the cache. Is there a way to solve this?

See https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016526150 for a workaround, but we still need a long term solution.
