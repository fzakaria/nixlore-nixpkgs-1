From: "jcouyang" <jcouyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synology-drive-client: libdbus-1.so.3 error
Date: Wed, 23 Jul 2025 13:39:49 +0000
Message-ID: <408444.c3108559331@nixpkgs.nixlore.dev>
In-Reply-To: <408444@nixpkgs.nixlore.dev>
References: <408444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408444#issuecomment-3108559331
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no issue from my side as well, libdbus is correctly referred
```
λ ~/ ldd ~/.SynologyDrive/SynologyDrive.app/bin/cloud-drive-ui | grep libdbus
        libdbus-1.so.3 => /nix/store/yi0knhi2qccafj49a8yd76rizllzx7bd-dbus-1.14.10-lib/lib/libdbus-1.so.3 (0x00007f5a207a7000)
λ ~/ nix-store --query --referers /nix/store/yi0knhi2qccafj49a8yd76rizllzx7bd-dbus-1.14.10-lib/lib/libdbus-1.so.3 | grep synology
/nix/store/16gjbv91j4lhsy8jxbw075nn2q0ynslv-synology-drive-client-3.5.1-16101
```
