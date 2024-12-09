From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: Update and revamp module
Date: Mon, 09 Dec 2024 05:55:49 +0000
Message-ID: <363074.c2526998285@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074#issuecomment-2526998285
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up some of the `inherit` statements and fixed the NixOS manual error (`literalExpression` was under `lib.types` rather than `lib`). Theoretically fully functional, but it still needs some more polish before I would consider it finished.
