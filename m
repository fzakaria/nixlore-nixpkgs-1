From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Thu, 11 Jul 2024 18:29:21 +0000
Message-ID: <325391.c2223622551@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2223622551
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that patch and it sadly still didn't work. I confirmed the variable was set with `systemctl show mealie`:

```
ALEMBIC_CONFIG_FILE=/nix/store/ks7di8rg60p6v4liw7fxrrgp4k0m4rfv-python3.11-mealie-1.9.0/config/alembic.ini
```

I also wiped Mealie's data directory and database and recreated them before starting.
