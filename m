From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.sqlalchemy_1_4: init at 1.4.51
Date: Mon, 15 Jan 2024 03:57:10 +0000
Message-ID: <278396.c1891263721@nixpkgs.nixlore.dev>
In-Reply-To: <278396@nixpkgs.nixlore.dev>
References: <278396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278396#issuecomment-1891263721
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/246233876/nixlog/1
```
Checking runtime dependencies for buildbot-3.10.1-py3-none-any.whl
  - sqlalchemy<1.5,>=1.3.0 not satisfied by version 1.4.51.dev0
```
https://github.com/NixOS/nixpkgs/blob/87b9bf8ea4bf9f961376e44a2c9d5ea9a5cf9207/pkgs/development/python-modules/sqlalchemy/default.nix#L55-L57

Seems the postPatch is needed for 1_4 so I've opened https://github.com/NixOS/nixpkgs/pull/281060.
