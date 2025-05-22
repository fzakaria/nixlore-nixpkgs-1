From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 22:46:55 +0000
Message-ID: <409823.c2902777581@nixpkgs.nixlore.dev>
In-Reply-To: <409823@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#issuecomment-2902777581
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use LLD on Darwin, add `lld` as a `nativeBuildInput` and set `NIX_CFLAGS_LINK` to `"-fuse-ld=lld"`. See [gst-plugins-rs][1] for an example of using LLD on Darwin with Rust.

[1]: https://github.com/NixOS/nixpkgs/blob/e3a39e5b47103de92d13b4f7809294ac730d5e1c/pkgs/development/libraries/gstreamer/rs/default.nix
