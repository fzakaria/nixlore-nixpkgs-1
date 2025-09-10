From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 10 Sep 2025 19:45:32 +0000
Message-ID: <267311.c3276293145@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3276293145
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased + updated (mostly patches to fix builds for qtwebkit and qtwebengine) + fixed a regression introduced in #335666

@ofborg build pkgsCross.aarch64-multiplatform.qutebrowser-qt5
@ofborg build pkgsCross.aarch64-darwin.qt5.full
