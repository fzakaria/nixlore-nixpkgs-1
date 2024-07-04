From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: add scala
Date: Thu, 04 Jul 2024 13:14:58 +0000
Message-ID: <323553.c2208966956@nixpkgs.nixlore.dev>
In-Reply-To: <323553@nixpkgs.nixlore.dev>
References: <323553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323553#issuecomment-2208966956
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally with:
```
 NIXPKGS_ALLOW_UNFREE=1 nix build --expr 'let pkgs = import ./. {}; in pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate [ "scala" ]' --impure
```

Run:
```
./result/bin/idea-ultimate
```
Scala shows as bundled plugin as expected:

![Welcome to IntelliJ IDEA_001](https://github.com/NixOS/nixpkgs/assets/2151333/a6c160d5-9afa-486e-97ce-88e0f3610a57)
