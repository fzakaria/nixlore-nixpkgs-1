From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sat, 04 May 2024 19:56:46 +0000
Message-ID: <309096.c2094362805@nixpkgs.nixlore.dev>
In-Reply-To: <309096@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#issuecomment-2094362805
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, driver stopped working when I tried to move it to `pkgs/by-name` directory. Do I still need to place it there? Would appreciate some help on this.

Upd: looks like it is related to the binary being i686. I tried to apply workounds from #305014 but it didn't help me much. With the following code:
https://gist.github.com/inexcode/d171bc70633ec7486b1a52956371fac2
I get `/nix/store/sghzssq970sqalbj0svk7flx6n5rrydf-cups-brother-dcpt310-1.0.1/opt/brother/Printers/dcpt310/lpd/brdcpt310filter: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory` and I'm not sure how to fix it.
