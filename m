From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.coffea: 2024.2.2 -> 2024.4.1
Date: Fri, 12 Apr 2024 09:12:26 +0000
Message-ID: <303043.c2051362884@nixpkgs.nixlore.dev>
In-Reply-To: <303043@nixpkgs.nixlore.dev>
References: <303043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303043#issuecomment-2051362884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Patching the import works fine](https://github.com/NixOS/nixpkgs/pull/303043/files#diff-9230e700646bd87e325a1afe5db7ff7341e26678a99c5b3d2dfc136fa8685990R124-R126).
However, [the number of tests that are now failing is enormous](https://gist.github.com/GaetanLepage/1c2900d59efaa21726920fdcb71aa848).
It doesn't look sensible to me to manually list them in `disabledTestPaths`...
