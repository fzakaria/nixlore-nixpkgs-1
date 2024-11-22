From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Fri, 22 Nov 2024 02:29:49 +0000
Message-ID: <357105.c2492754798@nixpkgs.nixlore.dev>
In-Reply-To: <357105@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#issuecomment-2492754798
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks complete, ready for merge - let me know if there's anything to do for the backport PR.

@PatrickDaG one thing to note for your PR - `cfg` currently points to `config.services.netbird.server.<component>`, which you changed to omit the `<component>` . You'll need to edit the `metricsPort` option to reflect that again when you rebase.
