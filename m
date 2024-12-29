From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: init at 2.42.0
Date: Sun, 29 Dec 2024 05:35:02 +0000
Message-ID: <367199.r2524884510@nixpkgs.nixlore.dev>
In-Reply-To: <367199@nixpkgs.nixlore.dev>
References: <367199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367199#pullrequestreview-2524884510
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested basic functionality with following commands, works fine
```sh
$ echo "name: Test" > project.yml
$ xcodegen --version
Version: 2.42.0
$ xcodegen
⚙️  Generating plists...
⚙️  Generating project...
No "base" settings found
No "debug config" settings found
No "release config" settings found
⚙️  Writing project...
Created project at /Users/dimitar/.cache/nixpkgs-review/pr-367199/Test.xcodeproj
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367199`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- xcodegen

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
