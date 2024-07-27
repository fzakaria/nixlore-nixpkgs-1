From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 07:16:30 +0000
Message-ID: <318226.rc1693910081@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693910081
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692828567 breaks building `elastix`. one issue with cmake files in `hdf5-cpp-1.14.4.3-dev`. finds files but when a `lib` or `lib/cmake` is appended see a failure, otherwise no failure. when that passes can't find opengl.  neither failures make sense to me. effing ef.

configure runs fine with patched cmake.
