From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.shapely:_2.0.1_=E2=86=92_2.0.?= =?utf-8?q?2?=
Date: Sun, 29 Oct 2023 06:52:56 +0000
Message-ID: <263989.rc1375379394@nixpkgs.nixlore.dev>
In-Reply-To: <263989.rc1375276452@nixpkgs.nixlore.dev>
References: <263989@nixpkgs.nixlore.dev> <263989.rc1375276452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263989#discussion_r1375379394
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -45,7 +45,10 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    rm -r shapely # prevent import of local shapely

It is related to this issue, https://github.com/NixOS/nixpkgs/issues/255262.
Changing the current directory is one of the workarounds.
