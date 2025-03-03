From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Mon, 03 Mar 2025 22:48:40 +0000
Message-ID: <386757.c2695742960@nixpkgs.nixlore.dev>
In-Reply-To: <386757@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#issuecomment-2695742960
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deployer, phing, psysh, phpinsights, paratest, pest have different hash.

box, phpdocumentor fail due to dangling symlink.
