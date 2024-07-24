From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Wed, 24 Jul 2024 13:44:28 +0000
Message-ID: <320084.c2247980156@nixpkgs.nixlore.dev>
In-Reply-To: <320084@nixpkgs.nixlore.dev>
References: <320084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320084#issuecomment-2247980156
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like #326406 merged early support for apple_sdks 12.3 -- would that resolve the blocker you mentioned @niklaskorz?

Draft PR is available at #329653 but is blocked until https://github.com/zed-industries/zed/pull/13343 is merged and released. As the draft is based on that PR branch, it however already builds and runs:
```
$ nix build "github:nixos/nixpkgs?ref=pull/329653/head#zed-editor"
$ result/bin/zed
```
https://github.com/user-attachments/assets/11a3ecf0-4a03-4307-aa17-ecf769a40f44

Edit: now correctly produces an app bundle, and the CLI also works now
