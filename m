From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.llama-index-core: 0.12.44 -> 0.12.46
Date: Wed, 09 Jul 2025 19:35:26 +0000
Message-ID: <422665.c3053779903@nixpkgs.nixlore.dev>
In-Reply-To: <422665@nixpkgs.nixlore.dev>
References: <422665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422665#issuecomment-3053779903
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux build failures are due to a timing-sensitive test in `sentence-transformers`. Fixed in #423862
