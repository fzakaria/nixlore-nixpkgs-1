From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-tauri package can not be used to build appimages for tauri apps
Date: Sun, 18 Jan 2026 12:23:17 +0000
Message-ID: <295720.c3765235798@nixpkgs.nixlore.dev>
In-Reply-To: <295720@nixpkgs.nixlore.dev>
References: <295720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295720#issuecomment-3765235798
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please look into either 1 making an [discussion on the tauri wiki with the traditional shell way eg. `tauri build`](https://wiki.nixos.org/wiki/Tauri) or two look into the nix [bundlers project](https://github.com/NixOS/bundlers), [which was recently just added appimage](https://github.com/NixOS/bundlers/pull/26).

If there is a issue with the `cargo-tauri.hook` please look into creating another issue.
