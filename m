From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.3 -> 10.0.0
Date: Sat, 18 Jan 2025 16:14:45 +0000
Message-ID: <374668.c2599773157@nixpkgs.nixlore.dev>
In-Reply-To: <374668@nixpkgs.nixlore.dev>
References: <374668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374668#issuecomment-2599773157
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC we also want to backport this to `release-24.11`, right?

The module defaults to the LTS release and opting into the non-LTS release via `services.forgejo.packages = pkgs.forgejo` is our way of breaking the stable channel guarantee and providing the latest version.

But maybe I am misremembering how we decided on that.
