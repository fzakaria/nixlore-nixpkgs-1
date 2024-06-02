From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: update `sha256` to fix hash mismatch
Date: Sun, 02 Jun 2024 01:51:01 +0000
Message-ID: <316524.c2143662429@nixpkgs.nixlore.dev>
In-Reply-To: <316524@nixpkgs.nixlore.dev>
References: <316524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316524#issuecomment-2143662429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `4.10` release of `ccache` was re-tagged

No, this is due to `git archive` replacing https://github.com/ccache/ccache/blob/v4.10/cmake/CcacheVersion.cmake#L25.
Fixed by https://github.com/NixOS/nixpkgs/pull/316558.
