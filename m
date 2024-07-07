From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nv-codec-headers: recreate under by-name"
Date: Sun, 07 Jul 2024 13:06:14 +0000
Message-ID: <325242.c2212444176@nixpkgs.nixlore.dev>
In-Reply-To: <325242@nixpkgs.nixlore.dev>
References: <325242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212444176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because [pkgs/by-name/nv/nv-codec-headers/package.nix](https://github.com/NixOS/nixpkgs/pull/325242/files#diff-3f4c9ac87583bb57efcdb1464abe956e24bb764da0a514f1146812074815700e)` does get `callPackage`'ed. Yeah, this is bad.
