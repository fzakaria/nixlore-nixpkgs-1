From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/exwm: fix services.xserver.windowManager.exwm.enable option
Date: Wed, 04 Dec 2024 13:20:49 +0000
Message-ID: <361714.r2478577738@nixpkgs.nixlore.dev>
In-Reply-To: <361714@nixpkgs.nixlore.dev>
References: <361714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361714#pullrequestreview-2478577738
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Code wise looks good, but please squash your commits accordingly to the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) guidelines. You should have only one commit similar to:

```
nixos/exwm: remove services.xserver.windowManager.exwm.enableDefaultConfig
```
