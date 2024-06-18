From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 18 Jun 2024 13:26:37 +0000
Message-ID: <317739.c2176101634@nixpkgs.nixlore.dev>
In-Reply-To: <317739@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#issuecomment-2176101634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed `remove packageManager key from package.json` for now because it didn't work like I envisioned it with the further testing I just did.
