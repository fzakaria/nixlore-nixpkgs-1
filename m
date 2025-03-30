From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sun, 30 Mar 2025 09:04:06 +0000
Message-ID: <392992.c2764461195@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2764461195
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is why I am confused. Even going straight from unstable, no dice.
```console
$ nix shell nixpkgs#mumble --command echo $QT_QPA_PLATFORM; which mumble; mumble
wayland
/nix/store/mi7qf9r1xw04x5fsq23rn5hr7z6dlndj-mumble-1.5.735/bin/mumble
… launches, then fails immediately
```
Could there be like a permissions change?

This is still present
```console
<W>2025-03-30 16:03:10.410 QSqlDatabase: QSQLITE driver not loaded
<W>2025-03-30 16:03:10.410 QSqlDatabase: available drivers: 
<W>2025-03-30 16:03:10.462 Updating application palette
<F>2025-03-30 16:03:20.072 Database: Failed initialization
```
