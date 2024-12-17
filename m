From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Tue, 17 Dec 2024 14:12:56 +0000
Message-ID: <365374.rc1888591532@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#discussion_r1888591532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix

The GSconnect thing was already backported in https://github.com/NixOS/nixpkgs/pull/365753. Though will will also need https://github.com/NixOS/nixpkgs/pull/365869.
