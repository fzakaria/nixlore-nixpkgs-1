From: "sjmonson" <sjmonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-power: 1.2.1 -> 1.2.2
Date: Thu, 24 Oct 2024 17:48:51 +0000
Message-ID: <350954.rc1815486615@nixpkgs.nixlore.dev>
In-Reply-To: <350954.rc1815258462@nixpkgs.nixlore.dev>
References: <350954@nixpkgs.nixlore.dev> <350954.rc1815258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350954#discussion_r1815486615
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/system76-power/Cargo.lock b/pkgs/by-name/sy/system76-power/Cargo.lock

No, if the Cargo.lock is inside the src tarball that is pulled then you just need to specify the hash of the file. [See documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#buildrustpackage-compiling-rust-applications-with-cargo-compiling-rust-applications-with-cargo) and the previous version of this package:
https://github.com/NixOS/nixpkgs/blob/76e0284e88749dcf441819fd6dd0c3fd9b710219/pkgs/by-name/sy/system76-power/package.nix#L17

However, I am actually not sure which method is actually preferred between what we do now vs the cargoHash field.
