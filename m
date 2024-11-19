From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 15:41:55 +0000
Message-ID: <357105.c2486067889@nixpkgs.nixlore.dev>
In-Reply-To: <357105@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#issuecomment-2486067889
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we're backporting this we should do it right and add a dedicated `metricsPort` option, you can just copy mine from the other PR. Sounds like a bad idea to rely on a default `extraOption`, those should only be used in special cases.
