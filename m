From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Sun, 06 Jul 2025 15:51:10 +0000
Message-ID: <419486.c3042053524@nixpkgs.nixlore.dev>
In-Reply-To: <419486@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#issuecomment-3042053524
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leaks `postgresql.dev` into the closure of any Postgres build.
