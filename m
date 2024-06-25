From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 25 Jun 2024 13:24:51 +0000
Message-ID: <317739.c2188963729@nixpkgs.nixlore.dev>
In-Reply-To: <317739@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#issuecomment-2188963729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share more details about the issue that made you remove it?

It needed to be in mkDerivation and inside fetchDeps and got more complicated the more deeply I tested it.
