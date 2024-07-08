From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Mon, 08 Jul 2024 09:47:01 +0000
Message-ID: <308283.c2213549309@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2213549309
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this issue while doing some random package fixups after https://github.com/NixOS/nixpkgs/pull/289517 : failing to generate non-empty completions will cause a build failure, so adding a guard for cross-compilation becomes more necessary.

Some extra discussion about how to possibly handle this happened in https://github.com/NixOS/nixpkgs/pull/316749 .
