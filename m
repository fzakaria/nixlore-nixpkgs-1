From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.03 -> 0.0.23.post1, add cuda support
Date: Wed, 07 Feb 2024 02:13:01 +0000
Message-ID: <285495.r1866754316@nixpkgs.nixlore.dev>
In-Reply-To: <285495@nixpkgs.nixlore.dev>
References: <285495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285495#pullrequestreview-1866754316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `passthru.skipBulkUpdate = true` to prevent this from happening again.
