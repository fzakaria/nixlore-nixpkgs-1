From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make luaPackages.sqlite work out of the box
Date: Thu, 30 May 2024 12:37:10 +0000
Message-ID: <315732.c2139463131@nixpkgs.nixlore.dev>
In-Reply-To: <315732@nixpkgs.nixlore.dev>
References: <315732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315732#issuecomment-2139463131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 315732` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lua54Packages.sqlite

  9 packages built:

- lua51Packages.sqlite
- lua51Packages.toml
- luaPackages.sqlite (lua52Packages.sqlite)
- luaPackages.toml (lua52Packages.toml)
- lua53Packages.sqlite
- lua53Packages.toml
- lua54Packages.toml
- luajitPackages.sqlite
- luajitPackages.toml
