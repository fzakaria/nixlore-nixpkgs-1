From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Add option for non-compressed 3D libraries
Date: Wed, 13 Aug 2025 15:58:26 +0000
Message-ID: <410513.c3184499813@nixpkgs.nixlore.dev>
In-Reply-To: <410513@nixpkgs.nixlore.dev>
References: <410513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410513#issuecomment-3184499813
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, also great when you are using a filesystem with transparent compression like btrfs. Here is the report of `compsize -x /nix/store/xxx-kicad-packages3d-xxx` on my system:
```
Processed 13678 files, 45642 regular extents (45642 refs), 0 inline.
Type       Perc     Disk Usage   Uncompressed Referenced  
TOTAL       17%      848M         4.6G         4.6G       
none       100%      1.1M         1.1M         1.1M       
zstd        17%      847M         4.6G         4.6G       
```
