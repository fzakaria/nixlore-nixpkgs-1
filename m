From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Python2 compatible version of chardet
Date: Mon, 14 Oct 2024 07:24:13 +0000
Message-ID: <348428.r2365593926@nixpkgs.nixlore.dev>
In-Reply-To: <348428@nixpkgs.nixlore.dev>
References: <348428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348428#pullrequestreview-2365593926
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There should be an entry for this package in [`pkgs/top-level/python2-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python2-packages.nix). Otherwise it won’t be actually available in the `python2Packages` set.

You can test that this package builds with:

```shell
NIXPKGS_ALLOW_INSECURE=1 nix-build -A python2Packages.chardet
```

The commit messages should follow [the conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). That is, they should be:

```
maintainers: add efirestone
python2Packages.chardet: init at 2.3.0
```
