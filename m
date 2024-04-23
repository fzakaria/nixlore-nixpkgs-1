From: "PrimaMateria" <PrimaMateria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Tue, 23 Apr 2024 07:57:44 +0000
Message-ID: <306091.c2071664141@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#issuecomment-2071664141
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are `.deb` assets available only for `arm64` and `amd64`, but none for `x86_64`. I'll attempt to add the `nix-update`.

There's a common issue when utilizing GitHub release assets as they're removed for older versions. I attempted to build from the source, but unfortunately, I was unsuccessful. It's an electron app within a monorepo managed by lerna.
