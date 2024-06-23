From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 17:09:08 +0000
Message-ID: <320122.rc1650131968@nixpkgs.nixlore.dev>
In-Reply-To: <320122.rc1650096138@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev> <320122.rc1650096138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#discussion_r1650131968
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/darwin.nix b/pkgs/by-name/pc/pcsx2/darwin.nix

That makes sense, @matteo-pacini, I'm alright with this being `x86_64-darwin` until Apple Silicon supports lands upstream and this can be built from source.
