From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.kserve: init at 0.12.1
Date: Mon, 22 Apr 2024 19:10:07 +0000
Message-ID: <304646.rc1575245300@nixpkgs.nixlore.dev>
In-Reply-To: <304646.rc1575052810@nixpkgs.nixlore.dev>
References: <304646@nixpkgs.nixlore.dev> <304646.rc1575052810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304646#discussion_r1575245300
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timing-asgi/default.nix b/pkgs/development/python-modules/timing-asgi/default.nix

Yes but unfortunately they are not present in the pypi archive:
```
Executing pytestCheckPhase
total 28
drwxr-xr-x 3 nixbld nixbld 4096 Apr 22 19:09 .
drwx------ 3 nixbld nixbld 4096 Apr 22 19:09 ..
-rw-r--r-- 1 nixbld nixbld 3657 Jan  2  1980 PKG-INFO
-rw-r--r-- 1 nixbld nixbld 2973 Jul 18  2023 README.md
-rw-r--r-- 1 nixbld nixbld  670 Apr 22 19:09 pyproject.toml
-rw-r--r-- 1 nixbld nixbld 3697 Jan  2  1980 setup.py
drwxr-xr-x 3 nixbld nixbld 4096 Apr 22 19:09 timing_asgi
```
