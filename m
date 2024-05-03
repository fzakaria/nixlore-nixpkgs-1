From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauri-beta: init at 2.0.0-beta.17
Date: Fri, 03 May 2024 15:17:06 +0000
Message-ID: <308819.rc1589348968@nixpkgs.nixlore.dev>
In-Reply-To: <308819.rc1589319090@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev> <308819.rc1589319090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819#discussion_r1589348968
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tauri/beta.nix b/pkgs/development/tools/rust/cargo-tauri/beta.nix
> @@ -0,0 +1,46 @@
> [...]
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "tauri";
> +  version = "2.0.0-beta.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "tauri-apps";
> +    repo = pname;

The `pname is there since tauri could change names and it's used twice in src.name`
