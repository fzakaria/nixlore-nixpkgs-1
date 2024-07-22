From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: fix eval with older nix versions
Date: Mon, 22 Jul 2024 18:02:29 +0000
Message-ID: <329210.c2243519934@nixpkgs.nixlore.dev>
In-Reply-To: <329210@nixpkgs.nixlore.dev>
References: <329210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329210#issuecomment-2243519934
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a PR cooking. There's another change needed.

```
nix shell nixpkgs#nixVersions.minimum --command nix-build -A shattered-pixel-dungeon
```
