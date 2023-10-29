From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sun, 29 Oct 2023 02:20:07 +0000
Message-ID: <264023.c1783979058@nixpkgs.nixlore.dev>
In-Reply-To: <264023@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023#issuecomment-1783979058
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also update the format, nativeBuildInputs, propagatedBuildInputs?
I would like to enable pythonImportsCheck and checkPhase.
I could not get the test passed on darwin.

related PRs
https://github.com/NixOS/nixpkgs/pull/242426
https://github.com/NixOS/nixpkgs/pull/253880
