From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qadwaitadecorations: init at 0.1.3
Date: Sat, 25 Nov 2023 09:22:44 +0000
Message-ID: <264774.c1826263100@nixpkgs.nixlore.dev>
In-Reply-To: <264774@nixpkgs.nixlore.dev>
References: <264774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264774#issuecomment-1826263100
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving up the modules for now, because using `qgnomeplatform` for Qt5 and `qadwaitadecorations-qt6` for Qt6 seems ideal for me. Adding `qadwaitadecorations-qt6` and `qt6.qtsvg` to `environment.systemPackages` and setting the environmental variable `QT_WAYLAND_DECORATION=adwaita` should work.

EDIT: `qt.enable = true` is also required, or Qt programs won't find the plugins in `systemPackages`
