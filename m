From: "dietmarw" <dietmarw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:51:30 +0000
Message-ID: <281814.c1900086814@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#issuecomment-1900086814
X-GitHub-Login: dietmarw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried 
```shell
$ nix-shell --pure -A result/bin/bsync 
error: getting status of '/home/dietmarw/.workspace/nixpkgs/pkgs/by-name/bs/bsync/default.nix': No such file or directory
```
but that is probably not the way to test this.
