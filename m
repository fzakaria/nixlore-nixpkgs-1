From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 13:22:34 +0000
Message-ID: <382774.rc1958232449@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958194990@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958194990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958232449
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "jsonschema-cli";
> +  version = "0.29.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-kpdvvCnMsHfogXmAqNeo1Cl1hZtCPHqkfhYm8ipWToo=";
> +  };

I have preferred using crate because of currently the GitHub repository does not save the Cargo.lock. Are there any documents explaining how to determine these methods?
