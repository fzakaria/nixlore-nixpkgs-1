From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sun, 12 Jan 2025 06:09:45 +0000
Message-ID: <372614.c2585603202@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585603202
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, you can even have the opposite crash with Qt apps. I tried `qownnotes -- -platformtheme gtk3` (QWidget app) and it crashed when opening a file with:

```
(qownnotes:507484): GLib-GIO-ERROR **: 07:07:03.086: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'qownnotes -- -platformtheme gtk3' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
