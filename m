From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.langgraph*: 20241206 update
Date: Sat, 07 Dec 2024 22:27:23 +0000
Message-ID: <362648.c2525329107@nixpkgs.nixlore.dev>
In-Reply-To: <362648@nixpkgs.nixlore.dev>
References: <362648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362648#issuecomment-2525329107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`langgraph-checkpoint-postgres` fails with:
```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux/setup: line 227: export: `=': not a valid identifier
/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux/setup: line 227: export: `LOGIN SUPERUSER': not a valid identifier
```
