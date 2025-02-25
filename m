From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmlive: rollback ffmpeg and add mime desktop
Date: Tue, 25 Feb 2025 22:37:43 +0000
Message-ID: <384589.r2642624193@nixpkgs.nixlore.dev>
In-Reply-To: <384589@nixpkgs.nixlore.dev>
References: <384589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384589#pullrequestreview-2642624193
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh wait, there is a hash mismatch on the desktop file:
```
error: hash mismatch in fixed-output derivation '/nix/store/cmkr25n5shvzaj75v8jgqmzn83ya7akd-dmlive-mime.desktop.drv':
         specified: sha256-k4h0cSfjuTZAYLjbaTfcye1aC5obd6D3tAZjgBV8xCI=
            got:    sha256-tMJFx/Wj61nJ4Zq01niQwtKEEXT8I7xF6GZPW+BQQmI=
```
