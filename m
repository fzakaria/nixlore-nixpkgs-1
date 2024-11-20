From: "klausweiss" <klausweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Wed, 20 Nov 2024 22:17:14 +0000
Message-ID: <357426.c2489649226@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2489649226
X-GitHub-Login: klausweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure!
```shell
> ls -hla /tmp/nix-build-steam-run-fhsenv-rootfs.drv-0/build

total 416K
drwxr-xr-x 2 nixbld13 nixbld 4,0K 11-20 23:02 ./
drwxr-xr-x 3 root     root   4,0K 11-20 23:02 ../
-rw-r--r-- 1 nixbld13 nixbld 398K 11-20 23:02 .attrs.json
-rw-r--r-- 1 nixbld13 nixbld 2,2K 11-20 23:02 .attrs.sh
-rw------- 1 nixbld13 nixbld 3,1K 11-20 23:02 env-vars
```

Here are the contents: https://gist.github.com/klausweiss/6218ceffd9a5d1fefc0d9fbd22725100
