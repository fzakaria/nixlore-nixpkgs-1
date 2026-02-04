From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 04 Feb 2026 12:30:05 +0000
Message-ID: <267311.c3847165843@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3847165843
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyqt6` and `pyqt-builder` still use `qmake` and from a glance it doesn't seem to be in good shape in Qt6 either. For example the hook is still registered in `envBuildHostHooks` instead of `envHostTargetHooks`.

> still bad, because cmake

Do tell more (we can take this elsewhere). In Qt5 cmake was relatively easy, but its scope was smaller.
