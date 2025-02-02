From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] freetube: 0.22.1 -> 0.23.1; build from source
Date: Sun, 02 Feb 2025 17:56:34 +0000
Message-ID: <378887.c2629492295@nixpkgs.nixlore.dev>
In-Reply-To: <378887@nixpkgs.nixlore.dev>
References: <378887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378887#issuecomment-2629492295
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the [cherry-pick check failure](https://github.com/NixOS/nixpkgs/actions/runs/13101006222/job/36549232574?pr=378887#step:3:38), I think it's because there were changes to `postFixup` that were not backported to stable (like https://github.com/NixOS/nixpkgs/commit/8ae2932d567cbe792ddfebd537be6fd66f594179 and https://github.com/NixOS/nixpkgs/commit/d637b85e25894c4039026967e7105c82d32ceab1). That said, this won't be a problem since we're removing `postFixup` entirely, since we're building from source now.
