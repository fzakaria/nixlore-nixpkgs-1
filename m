From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Wed, 25 Dec 2024 06:28:54 +0000
Message-ID: <367583.rc1897139855@nixpkgs.nixlore.dev>
In-Reply-To: <367583.rc1897085055@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev> <367583.rc1897085055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#discussion_r1897139855
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-Gt8TJ6VTvpqtpQuD4WYN45/gccfgnw13sKeMqHboTm8=";
> +
> +  # Integration tests do not run in Nix build environment due to needing to
> +  # create and build Cargo workspaces.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Cargo command to work with Nintendo 3DS project binaries. Based on cargo-psp.";

Done
