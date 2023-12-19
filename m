From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub, Attempt to free invalid pointer
Date: Tue, 19 Dec 2023 16:28:48 +0000
Message-ID: <275213.c1863093300@nixpkgs.nixlore.dev>
In-Reply-To: <275213@nixpkgs.nixlore.dev>
References: <275213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275213#issuecomment-1863093300
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. Running `LD_PRELOAD=/nix/store/hbqq0way8sy1z4zd1h5nvmmv1v2cxfp1-gperftools-2.10/lib/libtcmalloc_minimal.so:$LD_PRELOAD unityhub` fixes the issue.
