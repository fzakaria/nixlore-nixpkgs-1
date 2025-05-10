From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-vet: init at 0.1.4
Date: Sat, 10 May 2025 14:28:46 +0000
Message-ID: <405853.rc2083207984@nixpkgs.nixlore.dev>
In-Reply-To: <405853.rc2083119352@nixpkgs.nixlore.dev>
References: <405853@nixpkgs.nixlore.dev> <405853.rc2083119352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405853#discussion_r2083207984
X-GitHub-Login: dtomvan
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

I figured it's a good idea to submit a little patch to upstream, so that `versionCheckHook` can be added in the next release anyways, because that way r-ryantm can test whether its updates are sound. https://github.com/NixOS/nixpkgs-vet/pull/158
