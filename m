From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: bundle included settings presets
Date: Sun, 19 Jan 2025 18:36:50 +0000
Message-ID: <374925.r2561067084@nixpkgs.nixlore.dev>
In-Reply-To: <374925@nixpkgs.nixlore.dev>
References: <374925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374925#pullrequestreview-2561067084
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Issues seems to be resolved

```sh
$ git fetch origin pull/374925/head:push-ymptwpxxptxk
From https://github.com/NixOS/nixpkgs
 * [new ref]                   refs/pull/374925/head -> push-ymptwpxxptxk
$ git switch push-ymptwpxxptxk
Switched to branch 'push-ymptwpxxptxk'
$ nix-build -A xcodegen
/nix/store/9flcgf9pgzwk4yqqnjhmipgjh31kmc9i-xcodegen-2.42.0
$ echo "name: Test" > project.yml
$ ./result/bin/xcodegen --version
Version: 2.42.0
$ ./result/bin/xcodegen
⚙️  Generating plists...
⚙️  Generating project...
⚙️  Writing project...
Created project at /Users/dimitar/Projects/nixpkgs/Test.xcodeproj
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
