From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sonar: init at 1.3.0
Date: Mon, 07 Apr 2025 16:36:52 +0000
Message-ID: <396265.rc2031618345@nixpkgs.nixlore.dev>
In-Reply-To: <396265.rc2031583437@nixpkgs.nixlore.dev>
References: <396265@nixpkgs.nixlore.dev> <396265.rc2031583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396265#discussion_r2031618345
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sonar/package.nix b/pkgs/by-name/ca/cargo-sonar/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "cargo-sonar";
> +    tag = finalAttrs.version;
> +    hash = "sha256-f319hi6mrnlHTvsn7kN2wFHyamXtplLZ8A6TN0+H3jY=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-KLw6kAR2pF5RFhRDfsL093K+jk3oiSHLZ2CQvrBuhWY=";
> +

thanks, I didn't know about these :)
