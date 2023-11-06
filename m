From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3-gui: fix running on Wayland
Date: Mon, 06 Nov 2023 20:52:35 +0000
Message-ID: <262437.c1796415567@nixpkgs.nixlore.dev>
In-Reply-To: <262437@nixpkgs.nixlore.dev>
References: <262437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262437#issuecomment-1796415567
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using GNOME on NixOS unstable, we also have an additional report in https://github.com/NixOS/nixpkgs/issues/265087 who is using Wayland on an unspecified compositor. You need to run on a compositor on which QT defaults Wayland to on or set `QT_QPA_PLATFORM=wayland`. Otherwise it can default to XCB/X11 which brings a bunch of issues with high-DPI scaling.
