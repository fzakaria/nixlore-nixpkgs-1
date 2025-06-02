From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-04-14 -> 0-unstable-2025-05-30
Date: Mon, 02 Jun 2025 10:09:07 +0000
Message-ID: <412566.c2929823749@nixpkgs.nixlore.dev>
In-Reply-To: <412566@nixpkgs.nixlore.dev>
References: <412566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412566#issuecomment-2929823749
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure on `aarch64` does not affect core functionality. While further investigation is needed to resolve the issue, it should not block the merging of this PR. Skip the test seems to be a reasonable fix for now.
