From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: 0.22.2 -> 0.22.2-unstable-2024-08-13 (fix build)
Date: Fri, 16 Aug 2024 11:22:07 +0000
Message-ID: <335036.c2293325201@nixpkgs.nixlore.dev>
In-Reply-To: <335036@nixpkgs.nixlore.dev>
References: <335036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335036#issuecomment-2293325201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't this already fixed by https://github.com/NixOS/nixpkgs/pull/334824? At least `postPatch` should have been removed.
