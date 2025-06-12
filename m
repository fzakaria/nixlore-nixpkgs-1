From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.20.2 -> 2.20.3
Date: Thu, 12 Jun 2025 09:22:26 +0000
Message-ID: <415941.c2965819434@nixpkgs.nixlore.dev>
In-Reply-To: <415941@nixpkgs.nixlore.dev>
References: <415941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415941#issuecomment-2965819434
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like `postgresqlPackages.timescaledb.tests` is broken on master, i'll try bisecting, but shouldn't be a blocker
