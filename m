From: "camilosampedro" <camilosampedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Sun, 14 Jan 2024 22:06:17 +0000
Message-ID: <279716.c1891086699@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#issuecomment-1891086699
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to test it on a clean install inside of a QEMU VM

The thing I couldn't do is to run the review command. The whole VM seems to crash when I run:

```shell script
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 279716"
```

This crashes the VM even when running it without `sudo` permissions. I wonder if this is a bug and if there's anything to do about it.
