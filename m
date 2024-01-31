From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Wed, 31 Jan 2024 07:58:08 +0000
Message-ID: <284736.c1918574534@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1918574534
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this time Mathematica successfully launched! The command I used is
```shell
LD_LIBRARY_PATH=/nix/store/1n4yiax2bfz17j0gcm3c0xfxigd4rb2s-dbus-1.14.10-lib/lib/ mathematica
```
This makes me wonder why adding `dbus.lib` to the runtime dependencies does not fix this problem though.
