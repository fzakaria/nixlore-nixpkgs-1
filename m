From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2024-12-07
Date: Sat, 07 Dec 2024 21:20:01 +0000
Message-ID: <362830.rc1874565672@nixpkgs.nixlore.dev>
In-Reply-To: <362830.patch.c7905a153180@nixpkgs.nixlore.dev>
References: <362830@nixpkgs.nixlore.dev> <362830.patch.c7905a153180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362830#discussion_r1874565672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix

`gst-plugins-bad` should no longer be needed https://github.com/GNOME/gnome-control-center/commit/625f1e7a4ef87ed02e14605b567f98217f01a3e1 https://github.com/GNOME/gnome-control-center/commit/dd4e25ab6983230238e923e71c6695f158fb7113
