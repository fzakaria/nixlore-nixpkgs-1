From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudcompare: cannot mix incompatible Qt library
Date: Wed, 17 Jul 2024 12:23:37 +0000
Message-ID: <326802.c2233195054@nixpkgs.nixlore.dev>
In-Reply-To: <326802@nixpkgs.nixlore.dev>
References: <326802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326802#issuecomment-2233195054
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `QT_PLUGIN_PATH=/home/imincik/.nix-profile/lib/qt-5.15.12/plugins:/home/imincik/.nix-profile/lib/qt-6/plugins` environment variable set in my environment by default. The issue doesn't occur if I unset this variable.

With this fix, cloudcompare works:
```
$ unset QT_PLUGIN_PATH

$ ./result/bin/CloudCompare
```
