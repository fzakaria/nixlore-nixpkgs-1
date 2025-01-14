From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustCrate, defaultCrateOverrides}: remove
Date: Tue, 14 Jan 2025 16:18:27 +0000
Message-ID: <373744.rc1915163590@nixpkgs.nixlore.dev>
In-Reply-To: <373744.patch.02bd0ea36e2a@nixpkgs.nixlore.dev>
References: <373744@nixpkgs.nixlore.dev> <373744.patch.02bd0ea36e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744#discussion_r1915163590
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3679,21 +3679,6 @@
>    "rust-package-built-with-meson": [
>      "index.html#rust-package-built-with-meson"
>    ],
> -  "compiling-rust-crates-using-nix-instead-of-cargo": [

Please don't simply delete old locations, but redirect them to release notes. That way whoever has a bookmark will instantly find the reason why the thing they were using is gone.
