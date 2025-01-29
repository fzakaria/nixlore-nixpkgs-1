From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Wed, 29 Jan 2025 19:44:46 +0000
Message-ID: <373539.c2622685858@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2622685858
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why is it ignoring wayland to begin with?

qtbase ignores XDG_SESSION_TYPE=wayland on gnome due to https://bugreports.qt.io/browse/QTBUG-68619. That issue was created in 2018 and closed (fixed) in 2021. Not sure why they still ignore it.
