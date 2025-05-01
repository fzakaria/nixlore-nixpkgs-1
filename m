From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Reanimate pandoc on i686
Date: Thu, 01 May 2025 13:53:11 +0000
Message-ID: <403111.c2844887126@nixpkgs.nixlore.dev>
In-Reply-To: <403111@nixpkgs.nixlore.dev>
References: <403111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403111#issuecomment-2844887126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can resolve the bsb-http-chunked situation properly on staging/haskell-updates by applying https://github.com/blaze-builder/blaze-builder/pull/8 to blaze-builder, though it is maybe prudent to wait for upstream feedback for a bit.
