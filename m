From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.54.0 -> 0.58.5
Date: Mon, 15 Jul 2024 02:28:45 +0000
Message-ID: <322726.c2227609062@nixpkgs.nixlore.dev>
In-Reply-To: <322726@nixpkgs.nixlore.dev>
References: <322726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322726#issuecomment-2227609062
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322726` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pony-corral
- ponyc
```
Running phase: patchPhase
applying patch /nix/store/aqx8g4bvh8izji9wvkf408k60fbvc10d-disable-tests.patch
patching file packages/net/_test.pony
applying patch /nix/store/fqbbb9blmdjf03qh97z5j8ay331jdayf-make-safe-for-sandbox.patch
patching file lib/CMakeLists.txt
applying patch /nix/store/3vn29gi9gx7xf9cbx3czfh8kkcmnikb0-fix-darwin-build.patch
patching file src/libponyc/codegen/genexe.c
Hunk #1 FAILED at 296.
1 out of 1 hunk FAILED -- saving rejects to file src/libponyc/codegen/genexe.c.rej
```
Logs: https://termbin.com/m6qv
