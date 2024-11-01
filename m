From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todoman: 4.4.0 -> 4.5.0
Date: Fri, 01 Nov 2024 15:02:55 +0000
Message-ID: <347956.rc1825926675@nixpkgs.nixlore.dev>
In-Reply-To: <347956.r2410248226@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev> <347956.r2410248226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956#discussion_r1825926675
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix

Build fails
```
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:14: in <module>
    import pytz
E   ModuleNotFoundError: No module named 'pytz'
```
