From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Fri, 27 Dec 2024 02:34:26 +0000
Message-ID: <367583.rc1898197364@nixpkgs.nixlore.dev>
In-Reply-To: <367583.rc1895558584@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev> <367583.rc1895558584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#discussion_r1898197364
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-3ds";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {

I've ran the command, and confirmed it works. Thank you!
