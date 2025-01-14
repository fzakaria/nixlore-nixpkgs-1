From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 14 Jan 2025 19:15:10 +0000
Message-ID: <373273.c2590913199@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2590913199
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not work because libgbm was not a direct dependency of niri prior to https://github.com/NixOS/nixpkgs/commit/d209d800b7df2d4b05ea1266b14a47cba5da129b.

If you're on stable you can use `pkgs.niri.override { inherit (mesa-nixpkgs) mesa; }` instead
