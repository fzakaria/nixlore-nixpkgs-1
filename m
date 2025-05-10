From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-vet: init at 0.1.4
Date: Sat, 10 May 2025 13:18:06 +0000
Message-ID: <405853.rc2083143246@nixpkgs.nixlore.dev>
In-Reply-To: <405853.rc2083119352@nixpkgs.nixlore.dev>
References: <405853@nixpkgs.nixlore.dev> <405853.rc2083119352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405853#discussion_r2083143246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-H2JAIMJeVqp8xq75eLEBKiK2pBrgC7vgXXlqbrSUifE=";
> +
> +  nativeBuildInputs = [
> +    versionCheckHook
> +  ];

And now that I tried it properly, I realize that `nixpkgs-vet` doesn't print its version anywhere, so that check won't work. Removed.
