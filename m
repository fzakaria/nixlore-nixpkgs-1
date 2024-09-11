From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Wed, 11 Sep 2024 12:12:04 +0000
Message-ID: <341028.c2343498963@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2343498963
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually upstream question, IMO. One has to install qtwayland manually on any user-centric distro (such as Arch or Debian).

QT_QPA_DEFAULT_PLATFORM [is still](https://github.com/qt/qtbase/blob/1656a2f58c759c25e6a89435a65c1d0fceba8a09/src/gui/CMakeLists.txt#L31) xcb and changing it to wayland would likely require moving the platform plugin into qtbase so maybe it's worth to ask about changing QT_QPA_DEFAULT_PLATFORM upstream?
