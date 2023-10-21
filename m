From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] losslesscut-bin: 3.55.2 -> 3.58.0
Date: Sat, 21 Oct 2023 08:48:06 +0000
Message-ID: <261929.r1691216927@nixpkgs.nixlore.dev>
In-Reply-To: <261929@nixpkgs.nixlore.dev>
References: <261929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261929#pullrequestreview-1691216927
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The binary works well on `x86_64-linux`. The open-video functionality works, and input method works when exporting the video.

No backward incompatibility is documented in the [upstream release notes](https://github.com/mifi/lossless-cut/releases).

Tested on:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20231007.5a237ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - nixpkgs: `/nix/store/3fdrwsy2yi8rwxqylpd6vi2asraxq1nv-source`

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
