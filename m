From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gekko: init at 1.0.6
Date: Wed, 15 Nov 2023 13:21:06 +0000
Message-ID: <267470.r1732019563@nixpkgs.nixlore.dev>
In-Reply-To: <267470@nixpkgs.nixlore.dev>
References: <267470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267470#pullrequestreview-1732019563
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Code lgtm, but could you please format the code with nixpkgs-fmt?

```
$ nix shell nixpkgs#nixpkgs-fmt
$ nixpkgs-fmt pkgs/development/python-modules/gekko/default.nix
```
