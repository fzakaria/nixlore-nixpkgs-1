From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydot: 2.0.0 -> 3.0.2
Date: Sun, 24 Nov 2024 22:29:13 +0000
Message-ID: <349805.c2496278973@nixpkgs.nixlore.dev>
In-Reply-To: <349805@nixpkgs.nixlore.dev>
References: <349805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349805#issuecomment-2496278973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cwltool which is easy to fix using `packageOverrides`.
cc @veprbl
