From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_clickhouse_v24.3.2.23_=E2=86=92_v25.x?=
Date: Tue, 16 Jul 2024 18:59:12 +0000
Message-ID: <327700.c2231626926@nixpkgs.nixlore.dev>
In-Reply-To: <327700@nixpkgs.nixlore.dev>
References: <327700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327700#issuecomment-2231626926
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded `clickhouse` to the latest LTS. I'm a little bit concerned about having stable version as `clickhouse` package, I'd suggest making it the other way around. `clickhouse` == lts, and `clickhouse-stable` == latest stable
