From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: pin to python 3.11
Date: Mon, 15 Jul 2024 16:25:29 +0000
Message-ID: <325726.c2228907785@nixpkgs.nixlore.dev>
In-Reply-To: <325726@nixpkgs.nixlore.dev>
References: <325726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325726#issuecomment-2228907785
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use kicad from nixos-24.05. For example [this way](https://github.com/wentasah/nix-conf/commit/bc30d75cbf595b2f472b1a9bfc47bc4a707b517e). Or just run `nix run nixpkgs/nixos-24.05#kicad-small` (if you have flakes enabled).
