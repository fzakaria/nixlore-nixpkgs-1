From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 02 Dec 2024 12:06:18 +0000
Message-ID: <354543.c2511358983@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2511358983
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem to work:

Correct, we talked about this. This should:

```nix
(builtins.filter lib.isDerivation (builtins.attrValues nerd-fonts))
```
