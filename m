From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qpsolvers: refactor and add solvers clarabel and cvxopt
Date: Tue, 06 Feb 2024 21:04:36 +0000
Message-ID: <286802.r1866317363@nixpkgs.nixlore.dev>
In-Reply-To: <286802@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802#pullrequestreview-1866317363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably use `passthru.optional-dependencies`.
