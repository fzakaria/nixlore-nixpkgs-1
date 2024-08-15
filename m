From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-lightning: 2.3.3 -> 2.4.0
Date: Thu, 15 Aug 2024 21:58:46 +0000
Message-ID: <333415.c2292347042@nixpkgs.nixlore.dev>
In-Reply-To: <333415@nixpkgs.nixlore.dev>
References: <333415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333415#issuecomment-2292347042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 333415` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

Fails because `faiss` is broken.
This is already the case on `master` and thus not a regression.
