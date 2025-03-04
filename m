From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.14.0 -> 0.16.0
Date: Tue, 04 Mar 2025 17:07:03 +0000
Message-ID: <386862.r2658357558@nixpkgs.nixlore.dev>
In-Reply-To: <386862@nixpkgs.nixlore.dev>
References: <386862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386862#pullrequestreview-2658357558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Skimmed through [upstream diff](https://gitlab.gnome.org/jwestman/blueprint-compiler/-/compare/v0.14.0...v0.16.0)
  - The only relevant change is [support for libgirepository-2.0](https://gitlab.gnome.org/jwestman/blueprint-compiler/-/commit/ac70ea7403abebc895b3b60082842604156babfd).
- [x] Built a sample of reverse dependencies (12/91 packages): `nix-build -A gnome-feeds -A bottles-unwrapped -A muzika -A commit -A cartero -A notify-client -A gradience -A dynamic-wallpaper -A tangram -A passes -A escambo -A identity`

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
