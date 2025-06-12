From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit: run post-install script
Date: Thu, 12 Jun 2025 09:58:15 +0000
Message-ID: <413622.c2965957433@nixpkgs.nixlore.dev>
In-Reply-To: <413622@nixpkgs.nixlore.dev>
References: <413622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413622#issuecomment-2965957433
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisect shows that this breaks `nix-build -A postgresqlPackages.timescaledb.tests`
