From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 13:38:28 +0000
Message-ID: <347450.rc1793547563@nixpkgs.nixlore.dev>
In-Reply-To: <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793547563
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh

Can you test this script with:

```
nix-shell maintainers/scripts/update.nix --argstr package osu-lazer-bin
```

And make sure it works?
