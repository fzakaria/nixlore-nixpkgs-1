From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 15 Apr 2024 12:23:42 +0000
Message-ID: <270372.c2056726961@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2056726961
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more nitpick... bin directory should have only app's executable:
```shell
❯  ls /nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/bin 
7zz  libe_sqlite3.so  libHarfBuzzSharp.so  libSkiaSharp.so  NexusMods.App  SharpZstd.Native.linux-x64.so
```
