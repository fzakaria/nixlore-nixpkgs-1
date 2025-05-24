From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4192 -> 4200, sublime4-dev: 4196 -> 4199
Date: Sat, 24 May 2025 11:26:31 +0000
Message-ID: <410435.c2906782242@nixpkgs.nixlore.dev>
In-Reply-To: <410435@nixpkgs.nixlore.dev>
References: <410435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410435#issuecomment-2906782242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `nix-shell maintainers/scripts/update.nix --argstr path sublime4-dev --argstr commit true` to update the package. That automatically bumps hashes for all platforms.
