From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 21 Apr 2025 19:43:19 +0000
Message-ID: <400417.c2819353107@nixpkgs.nixlore.dev>
In-Reply-To: <400417@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#issuecomment-2819353107
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you squash your commits into 2, being the first one where you add yourself in the maintainer list and the other one where you create the package definiton, for better references and guidelines refer to: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

another thing I've taken a look at how the package is defined, could you instead of fetching from the package from the release, build it using the proper nix expressions/helpers i.e of a PR that builds a rust binary #399316
