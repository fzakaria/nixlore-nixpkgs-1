From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Thu, 18 Jan 2024 13:37:07 +0000
Message-ID: <278098.c1898495526@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1898495526
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka dunno when but I can try. If the maintainer wants to tackle the verbose help part of my issue, I would be grateful too, ie:
```
usages:
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 authorize-account
  [-h] [applicationKeyId] [applicationKey]
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 cancel-all-unfinished-large-files
  [-h] bucketName
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 cancel-large-file
```
