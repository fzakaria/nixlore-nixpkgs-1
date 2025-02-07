From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedpyright: 1.23.1 -> 1.26.0; add misilelab to maintainers
Date: Fri, 07 Feb 2025 18:20:16 +0000
Message-ID: <371176.c2643679181@nixpkgs.nixlore.dev>
In-Reply-To: <371176@nixpkgs.nixlore.dev>
References: <371176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371176#issuecomment-2643679181
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
asedpyright> /nix/store/h49hyia5jqz844j4gsyr1fq7hkz80yld-basedpyright-1.26.0/lib/node_modules/pyright-root/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/k1r91cjalyc2mzzllpv5hklhqn8wvgjr-nodejs-22.12.0/bin/node"
basedpyright> /nix/store/h49hyia5jqz844j4gsyr1fq7hkz80yld-basedpyright-1.26.0/lib/node_modules/pyright-root/langserver.index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/k1r91cjalyc2mzzllpv5hklhqn8wvgjr-nodejs-22.12.0/bin/node"
basedpyright> Running phase: installCheckPhase
basedpyright> Executing versionCheckPhase
basedpyright> Successfully managed to find version 1.26.0 in the output of the command /nix/store/h49hyia5jqz844j4gsyr1fq7hkz80yld-basedpyright-1.26.0/bin/basedpyright --version
basedpyright> basedpyright 1.26.0
basedpyright> based on pyright 1.1.393
basedpyright> Finished versionCheckPhase
basedpyright> no Makefile or custom installCheckPhase, doing nothing
equal-contents-simple-type-checking> Checking:
equal-contents-simple-type-checking> simple type checking
equal-contents-simple-type-checking> expected /nix/store/418z8y4nw45s90gnii0332bn9zkhy3zl-expected and actual /nix/store/k282dy62m897j3x3dvq39146bzd1pik1-actual match.
equal-contents-simple-type-checking> OK
```

cc @GaetanLepage, if you still use basedpyright I invite you to give a look at this PR.
