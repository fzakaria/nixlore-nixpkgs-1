From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.31 -> 1.5.32
Date: Sat, 19 Apr 2025 11:08:20 +0000
Message-ID: <399949.rc2051454564@nixpkgs.nixlore.dev>
In-Reply-To: <399949.patch.4344578f9d2d@nixpkgs.nixlore.dev>
References: <399949@nixpkgs.nixlore.dev> <399949.patch.4344578f9d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399949#discussion_r2051454564
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix

https://github.com/ibus/ibus/commit/7b30d32d063043732a8a3abfb3c148279d6c70c0 added explicit `wayland-protocols` so it should be added to `buildInputs` (it only works because it is propagated by some other dependency but it is best to not rely on that).
