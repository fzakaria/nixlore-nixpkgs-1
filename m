From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-git-helper: 2.0.0 -> 3.0.0
Date: Fri, 19 Dec 2025 13:34:16 +0000
Message-ID: <345072.c3675110672@nixpkgs.nixlore.dev>
In-Reply-To: <345072@nixpkgs.nixlore.dev>
References: <345072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345072#issuecomment-3675110672
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium I just noticed that a literal `$TMPDIR` appears in the output since your changes here:
```
$ ls -l /nix/store/ghbk980dam6alii4w5cnwwgcpdwh9vds-pass-git-helper-4.0.0/
total 34
dr-xr-xr-x 3 root root 3 1970-01-01 01:00 '$TMPDIR'/
dr-xr-xr-x 2 root root 4 1970-01-01 01:00  bin/
dr-xr-xr-x 3 root root 3 1970-01-01 01:00  lib/
dr-xr-xr-x 2 root root 3 1970-01-01 01:00  nix-support/
```
