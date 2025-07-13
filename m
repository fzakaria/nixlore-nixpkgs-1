From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: disable test that segfaults on Darwin
Date: Sun, 13 Jul 2025 18:35:33 +0000
Message-ID: <422742.c3067233057@nixpkgs.nixlore.dev>
In-Reply-To: <422742@nixpkgs.nixlore.dev>
References: <422742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422742#issuecomment-3067233057
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in #424873 due to underlying cause in torch.
