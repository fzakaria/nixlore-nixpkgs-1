From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: 2.2.6 -> 3.0.0
Date: Tue, 24 Oct 2023 16:53:26 +0000
Message-ID: <262755.r1695429292@nixpkgs.nixlore.dev>
In-Reply-To: <262755@nixpkgs.nixlore.dev>
References: <262755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262755#pullrequestreview-1695429292
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

needs additional dependencies now that it create systray icons

```sh
/nix/store/n8ixbjjmx8rckl7n7jp56di93kdfzfm9-cinny-desktop-3.0.0/bin/cinny
thread 'main' panicked at 'Failed to load ayatana-appindicator3 or appindicator3 dynamic library
libayatana-appindicator3.so.1: cannot open shared object file: No such file or directory
libappindicator3.so.1: cannot open shared object file: No such file or directory
libayatana-appindicator3.so: cannot open shared object file: No such file or directory
libappindicator3.so: cannot open shared object file: No such file or directory', /build/cinny-desktop-3.0.0-vendor.tar.gz/libappindicator-sys/src/lib.rs:41:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
