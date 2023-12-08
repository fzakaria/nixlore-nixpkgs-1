From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Fri, 08 Dec 2023 11:41:37 +0000
Message-ID: <272563.c1847035775@nixpkgs.nixlore.dev>
In-Reply-To: <272563@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#issuecomment-1847035775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't move `postPatch`. It's idiomatic to place this next to other phase related definitions, as before.

Nope, the standard place for it is right after src and before any hashes it influences.
