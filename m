From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Fri, 08 Dec 2023 13:34:55 +0000
Message-ID: <264621.c1847174910@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1847174910
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without overriding withVPL
```
❯ nix path-info -Sh  .#ffmpeg
/nix/store/2n5aqxbl1a9v1azlm48ffdrl19a8crsb-ffmpeg-6.1-bin       490.6M
/nix/store/rbfmrvqjg3jansapsw2f2hz0lyil8qyv-ffmpeg-6.1-man         1.3M
```
with overriding withVpl
```
/nix/store/mn05fi75dj88dwipcw7x3vizf2acril5-ffmpeg-6.1-bin          491.3M
/nix/store/syp49jg5a85kvnxn5rnbc0wsjbspa2x5-ffmpeg-6.1-man         1.3M
```
