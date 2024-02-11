From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remove /nix/store prefix from backblaze-b2 --help ?
Date: Sun, 11 Feb 2024 17:51:18 +0000
Message-ID: <288102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288102
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

similar to what I had reported in https://github.com/NixOS/nixpkgs/issues/278098

would it be possible to change the output (I am using  `(backblaze-b2.override({ execName = "b2";}))` ):
```
$ b2 --help
  /nix/store/ifkw8cxs2xygypgsb3ax87jd5zjadla7-backblaze-b2-3.15.0/bin/b2 authorize-account [-h]  [applicationKeyId] [applicationKey]
  /nix/store/ifkw8cxs2xygypgsb3ax87jd5zjadla7-backblaze-b2-3.15.0/bin/b2 cancel-all-unfinished-large-files [-h] bucketName
  /nix/store/ifkw8cxs2xygypgsb3ax87jd5zjadla7-backblaze-b2-3.15.0/bin/b2 cancel-large-file [-h] fileId
```
to
```
usages:
b2 authorize-account   [-h] [applicationKeyId] [applicationKey]
b2 cancel-all-unfinished-large-files  [-h] bucketName
```

I didn't see anything in the nix code so maybe it's an upstream issue or a bad interaction between upstream and nix.

  

cc maintainers:

@hrdinka @kevincox @tomhoule

## Technical details
nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288102
