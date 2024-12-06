From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] dri-pkgconfig-stub: init, use in Chromium
Date: Fri, 06 Dec 2024 11:18:09 +0000
Message-ID: <362375.c2522930912@nixpkgs.nixlore.dev>
In-Reply-To: <362375@nixpkgs.nixlore.dev>
References: <362375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362375#issuecomment-2522930912
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails
```
       >        error: attribute 'driverLink' missing
       >        at /nix/store/z0ixvdzsrm6x1qnhaydkphdldbm6zyfd-source/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix:6:20:
       >             5|   text = ''
       >             6|     dridriverdir=${mesa.driverLink}/lib/dri
       >              |                    ^
       >             7|
       > Command exited with non-zero status 1
```
