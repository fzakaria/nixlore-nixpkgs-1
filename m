From: "zestsystem" <zestsystem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Atlas_0.14.1=E2=86=92_0.15.0?=
Date: Mon, 13 Nov 2023 16:11:17 +0000
Message-ID: <267136.c1808472626@nixpkgs.nixlore.dev>
In-Reply-To: <267136@nixpkgs.nixlore.dev>
References: <267136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267136#issuecomment-1808472626
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup I'm stuck there as well. I think the issue has to do with this change in atlas:

cmd/internal/sqlparse/pgparse: move to pgquery (https://github.com/ariga/atlas/pull/2143)

I was able to find this from discourse: 
https://discourse.nixos.org/t/trouble-packaging-sqlc/18261/9

Trying the solution mentioned in the discourse leads to a different error and the runVend flag does not work either.
