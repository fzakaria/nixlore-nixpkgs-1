From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: 3.0.2 -> 3.0.4
Date: Sun, 01 Jun 2025 22:09:30 +0000
Message-ID: <410243.rc2119649819@nixpkgs.nixlore.dev>
In-Reply-To: <410243.patch.dd7435fe61e2@nixpkgs.nixlore.dev>
References: <410243@nixpkgs.nixlore.dev> <410243.patch.dd7435fe61e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410243#discussion_r2119649819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix

`app/tests/create_test_env.sh` in `postPatch` can be removed:

https://github.com/GNOME/gimp/commit/54697c1d3ce5cf00133c90ef057350df12cebd94
