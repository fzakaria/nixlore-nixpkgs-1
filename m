From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neotest: disable tests on darwin
Date: Tue, 11 Jun 2024 12:36:43 +0000
Message-ID: <319052.c2160655741@nixpkgs.nixlore.dev>
In-Reply-To: <319052@nixpkgs.nixlore.dev>
References: <319052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319052#issuecomment-2160655741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319052` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- lua52Packages.neotest
- lua53Packages.neotest
- lua54Packages.neotest
- luajitPackages.neotest

  2 packages built:

- lua51Packages.neotest
- vimPlugins.neotest
