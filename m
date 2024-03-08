From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: 4.2 -> 4.3
Date: Fri, 08 Mar 2024 08:02:17 +0000
Message-ID: <292845.c1985222787@nixpkgs.nixlore.dev>
In-Reply-To: <292845@nixpkgs.nixlore.dev>
References: <292845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292845#issuecomment-1985222787
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine on my side (GNOME Wayland), though. Is the failure a regression of this PR?

```
[nix-shell:~/.cache/nixpkgs-review/pr-292845]$ photoqt 
2024-03-08 08:52:10.543 [W] ::::0: QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
        Available styles: Windows, Fusion

PhotoQt v4.3
 > Validating configuration... 
 >> Done!

2024-03-08 08:52:10.621 [W] pqc_scriptsother.cpp::bool PQCScriptsOther::takeScreenshots()::55: Error taking screenshot for screen # 0
2024-03-08 08:52:11.150 [W] ::::0: The cached device pixel ratio value was stale on window expose.  Please file a QTBUG which explains how to reproduce.
```
