From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: remove unnecessary overrides, backport upstream patch for build 1.0 compatibility
Date: Tue, 24 Oct 2023 16:10:17 +0000
Message-ID: <263139.r1695332787@nixpkgs.nixlore.dev>
In-Reply-To: <263139@nixpkgs.nixlore.dev>
References: <263139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263139#pullrequestreview-1695332787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please keep the poetry-core override? Poetry needs an exact version of it and the override will have to be added back with the next update.
