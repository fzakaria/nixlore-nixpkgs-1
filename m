From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Thu, 27 Feb 2025 16:06:00 +0000
Message-ID: <375043.c2688415329@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#issuecomment-2688415329
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recently released 0.12.0, so I updated the PR accordingly (and removed a check that's no longer needed since PR #375038 got merged). I had a quick look at the [upstream diff between 0.12.0-rc4 and 0.12.0](https://github.com/brailcom/speechd/compare/0.12.0-rc4...0.12.0). It looks fine to me. Tested compilation again both on `aarch64-darwin` and `x86_64-linux`.

@jtojnar: Could you take another look at this? Would love to get this merged. :slightly_smiling_face:
