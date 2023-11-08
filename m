From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{crypton,SHA}: disable tests on aarch32
Date: Wed, 08 Nov 2023 16:44:36 +0000
Message-ID: <266213.c1802271011@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213#issuecomment-1802271011
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu Maybe you could disable the use of `shellcheck` in `writeShellApplication` on `armv7l-linux`, citing this PR?

https://github.com/NixOS/nixpkgs/pull/266298
