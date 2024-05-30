From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Thu, 30 May 2024 20:06:02 +0000
Message-ID: <284161.r2089264681@nixpkgs.nixlore.dev>
In-Reply-To: <284161@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#pullrequestreview-2089264681
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good just think prepend/append are more standard terms and `lib.optionalString` simplifies the logic and is more idiomatic for Nix.
