From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 26 Jun 2024 13:34:25 +0000
Message-ID: <274052.c2191718274@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2191718274
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> draupnir.tests
{
  draupnir = «error: A definition for option `nodes.draupnir.services.draupnir.settings.autojoinOnlyIfManager' is not of type `boolean'. Definition values:
- In `/home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/nixos/modules/services/matrix/draupnir.nix': null»;
}
# and
 error: A definition for option `nodes.draupnir.services.draupnir.settings.automaticallyRedactForReasons' is not of type `list of string'. Definition values:
       - In `/home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/nixos/modules/services/matrix/draupnir.nix': null
```
EDIT: I rebased my [branch](https://github.com/TheArcaneBrony/nixpkgs/compare/master...teutat3s:nixpkgs:draupnir-pr) and tests pass for me. Feel free to include the additional test without `pantalaimon` in this PR as well.
