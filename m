From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Thu, 08 Feb 2024 09:12:50 +0000
Message-ID: <285249.c1933645308@nixpkgs.nixlore.dev>
In-Reply-To: <285249@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#issuecomment-1933645308
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I got `torch` to build without NNPACK, see https://github.com/GaetanLepage/nixpkgs/pull/1 commit 186bbe1ad7059bebfae09a97077a5a0565d4ca2b I also tried adding `six` to the `nativeBuildInputs` (didn't help)

Same problem happened for @jkachmar https://github.com/NixOS/nixpkgs/issues/283343
