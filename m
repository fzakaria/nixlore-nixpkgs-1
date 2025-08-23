From: "HypertextEye" <HypertextEye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 23 Aug 2025 20:52:11 +0000
Message-ID: <425219.c3217407401@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3217407401
X-GitHub-Login: HypertextEye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt info: Could not load the Qt platform plugin "wayland" in "" even though it was found.

ArchWiki and Hyprland Wiki have a suggestion:
`QT_QPA_PLATFORM="wayland;xcb"`
Setting the environment like this enables Qt to fallback on X11 if Wayland fails for whatever reason. 

[ArchWiki Wayland](https://wiki.archlinux.org/title/Wayland#GUI_libraries)
[Hyprland Wiki Environment Variables](https://wiki.hypr.land/Configuring/Environment-variables/)
