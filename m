From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.cmake-extras: 1.7 -> 1.8
Date: Sun, 09 Feb 2025 10:03:20 +0000
Message-ID: <380514.c2646156883@nixpkgs.nixlore.dev>
In-Reply-To: <380514@nixpkgs.nixlore.dev>
References: <380514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380514#issuecomment-2646156883
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only package build failure I'm seeing on my end is `net-cpp`, which is preexisting and gets addressed separately.

Added experimental Qt6 support breaks cmake-extras-based QML plugin installation of `lomiri.lomiri-indicator-network`, which breaks `nixosTests.lomiri-system-settings`. Will fix via force-push.
