From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add Vanadium5000
Date: Thu, 03 Jul 2025 17:12:24 +0000
Message-ID: <422139.r2983970459@nixpkgs.nixlore.dev>
In-Reply-To: <422139@nixpkgs.nixlore.dev>
References: <422139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422139#pullrequestreview-2983970459
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add yourself to the maintainers-list.nix file *in the same PR where you introduced the package that you're maintaining*, so in https://github.com/NixOS/nixpkgs/pull/422096.

It should be in a separate commit, but the same PR. The commit should be *before* the commit introducing the package.
