From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Tue, 29 Apr 2025 15:03:42 +0000
Message-ID: <402789.rc2066773967@nixpkgs.nixlore.dev>
In-Reply-To: <402789.rc2066031171@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.rc2066031171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2066773967
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holod/package.nix b/pkgs/by-name/ho/holod/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pkg-config,
> +  protobuf,
> +  pcre2,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "holod";

I think it would be more correct to use the package name ([holo-daemon](https://github.com/holo-routing/holo/blob/76923e23ca7f6d814bdada38276cd4797a5f604d/holo-daemon/Cargo.toml#L2C9-L2C20)) rather than the executable's name, as mentioned above.
