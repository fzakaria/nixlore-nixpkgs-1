From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Fri, 01 Dec 2023 21:44:16 +0000
Message-ID: <270909.c1836818348@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#issuecomment-1836818348
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im guessing this version of timescaledb doesnt support postgres16. I dont really like the fact that we need to support another version of pgrx, but i dont see a betyer solution.

can we create issue upstream to update timescaledb_toolkit to use latest cargo-pgrx ?
