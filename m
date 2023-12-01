From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Fri, 01 Dec 2023 19:11:55 +0000
Message-ID: <271508.c1836637943@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1836637943
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [binary output](https://github.com/jarun/advcpmv/blob/master/install.sh#L17-L18) after running the `install.sh` in the advcpmv repo would be `advcp` and `advmv`
[nnn wiki](https://github.com/jarun/nnn/wiki/Advanced-use-cases#cp-mv-progress) need the binary with name `cpg` and `mvg` for the flag -r to work.
So [advcpmv AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=advcpmv#n38) symlink `advcp` and `advmv` to `cpg` and `mvg` respectively.
