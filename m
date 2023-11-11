From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: 0.2.1 -> 0.3.0
Date: Sat, 11 Nov 2023 11:39:20 +0000
Message-ID: <266835.r1726046873@nixpkgs.nixlore.dev>
In-Reply-To: <266835@nixpkgs.nixlore.dev>
References: <266835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266835#pullrequestreview-1726046873
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
basic test worked.
```sh
result/bin/sqlint <<SQL
select
a,
b,
c
from "table";
SQL
```
Result of `nixpkgs-review pr 266835` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    1 package built:

- sqlint

Reviewed-by: ghost <ghost@users.noreply.github.com>
