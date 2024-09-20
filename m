From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:26:54 +0000
Message-ID: <341219.c2362853564@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362853564
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
27 directories, 17 files
fabian@nixos ~/D/O/n/main (main)> rm -rf ~/.local/share/Steam/ubuntu12_32/
fabian@nixos ~/D/O/n/main (main)> rm -rf ~/.local/share/Steam/ubuntu12_64
fabian@nixos ~/D/O/n/main (main)> rm -rf ~/.local/share/Steam/linux32
fabian@nixos ~/D/O/n/main (main)> rm -rf ~/.local/share/Steam/linux64
fabian@nixos ~/D/O/n/main (main)> steam
steam.sh[338129]: Running Steam on nixos 24.11 64-bit
steam.sh[338129]: STEAM_RUNTIME is enabled automatically
steam.sh[338129]: Unpack runtime failed, error code 1
steam.sh[338129]: Error: Couldn't set up the Steam Runtime. Are you running low on disk space?
Continuing...
/home/fabian/.local/share/Steam/steam.sh: line 95: LD_LIBRARY_PATH: unbound variable
fabian@nixos ~/D/O/n/main (main) [1]> rm -rf ~/.local/share/Steam/steam/
fabian@nixos ~/D/O/n/main (main)> steam
steam.sh[338307]: Running Steam on nixos 24.11 64-bit
steam.sh[338307]: STEAM_RUNTIME is enabled automatically
steam.sh[338307]: Unpack runtime failed, error code 1
steam.sh[338307]: Error: Couldn't set up the Steam Runtime. Are you running low on disk space?
Continuing...
/home/fabian/.local/share/Steam/steam.sh: line 95: LD_LIBRARY_PATH: unbound variable
fabian@nixos ~/D/O/n/main (main) [1]> rm -rf ~/.local/share/Steam/steam.sh
fabian@nixos ~/D/O/n/main (main)> steam
```

this caused steam to redownload something (not a lot) but still crashed

```
fabian@nixos ~/D/O/n/main (main)> rm -rf ~/.local/share/Steam/
fabian@nixos ~/D/O/n/main (main)> steam
```

this caused steam to redownload about 468 MB but also crashed
