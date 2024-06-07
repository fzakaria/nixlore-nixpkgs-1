From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Fri, 07 Jun 2024 08:09:15 +0000
Message-ID: <317927.c2154318849@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2154318849
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't think anything speaks against having a buildPnpmPackage function as long as the hooks are also usable in more complex scenarios outside of buildPnpmPackage (just like with the current hooks for npm)

also maybe `pnpm.buildPackage` would be a better name and more consistent with `pnpm.fetchDeps`?
just a suggestion let me know what you think
