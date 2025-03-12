From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Wed, 12 Mar 2025 21:46:51 +0000
Message-ID: <389291.r2679947842@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#pullrequestreview-2679947842
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirming `ax25` module is present:

```
$ nix build .#linuxPackages_ham.kernel
$ ls -lah result/lib/modules/6.13.6/kernel/net/ax25/
total 41K
dr-xr-xr-x  2 root root   3 Jan  1  1970 .
dr-xr-xr-x 58 root root  58 Jan  1  1970 ..
-r--r--r--  1 root root 38K Jan  1  1970 ax25.ko.xz
```

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
