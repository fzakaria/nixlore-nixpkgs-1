From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Sat, 23 Dec 2023 19:33:54 +0000
Message-ID: <276145.c1868357273@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868357273
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we already put that logic into another file (with ssl_implementation = wolfssl; instead of using "useWolfssl" as a flag on the package) so going with the additional argument sounds like the logical thing to do

Okay, thanks :) I've changed the PR branch accordingly.
