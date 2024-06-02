From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-icon-theme: 46.0 -> 46.2
Date: Sun, 02 Jun 2024 14:51:50 +0000
Message-ID: <316416.c2143887628@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416#issuecomment-2143887628
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest adding both icon themes to the list of default installation of GNOME. 

`adwaita-icon-theme` is enabled by default on GNOME currently and apps that rely on DEs default icon theme like Kate and Dolphin, see poor experience of users. Ideally GNOME should fix it themselves, but that's not gonna be happening as you can see in the upstream thread.

GNOME desktop itself does not make it clear that one needs to install the "legacy" icon theme.
