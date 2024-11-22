From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: gcc13 -> gcc14 (again)
Date: Fri, 22 Nov 2024 13:55:08 +0000
Message-ID: <356812.c2493824995@nixpkgs.nixlore.dev>
In-Reply-To: <356812@nixpkgs.nixlore.dev>
References: <356812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356812#issuecomment-2493824995
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found another regression. The default boost version (1.81) does not compile with GCC 14 when using `cstdfloat_limits.hpp`.

See https://github.com/boostorg/math/issues/992, it is fixed in 1.85 (https://github.com/boostorg/math/commit/b3a21bcbcbd95c23da594ff53c3a48e38f0ff9f3).

By the way, the kcoreaddons failure did not appear when building again..
