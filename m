From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Thu, 19 Dec 2024 14:56:25 +0000
Message-ID: <365374.rc1892393394@nixpkgs.nixlore.dev>
In-Reply-To: <365374.rc1888591532@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev> <365374.rc1888591532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#discussion_r1892393394
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix

Thanks. I rebased, which automatically dropped the https://github.com/NixOS/nixpkgs/pull/365753 backport, and https://github.com/NixOS/nixpkgs/pull/365869 is now handled with the normal backport bot/label.
