From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Mon, 21 Jul 2025 12:44:08 +0000
Message-ID: <424306.c3096616523@nixpkgs.nixlore.dev>
In-Reply-To: <424306@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#issuecomment-3096616523
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark

```text
unpacking source archive /private/tmp/nix-build-source.drv-2/GenEiUniverSans-1.1.zip
Non-UTF8 data omitted from the log.
        Illegal byte sequence
do not know how to unpack source archive /private/tmp/nix-build-source.drv-2/GenEiUniverSans-1.1.zip
error: builder for '/nix/store/0y71ghd6msdns0nfj727jxjxsz41zlj7-source.drv' failed with exit code 1;
```

I think I have the same Mac-specific `fetchzip` issue as below; Linux builds are passing. May I simply limit the platform to Linux?

https://github.com/NixOS/nixpkgs/blob/e364990b50adfbb8c32c1316903652f37834538c/pkgs/by-name/ba/bash-completion/package.nix#L16-L19
