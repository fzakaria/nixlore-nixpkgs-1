From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-tr-extractor: init at 1.12.1
Date: Thu, 10 Jul 2025 06:10:25 +0000
Message-ID: <423433.rc2196679832@nixpkgs.nixlore.dev>
In-Reply-To: <423433.rc2196407775@nixpkgs.nixlore.dev>
References: <423433@nixpkgs.nixlore.dev> <423433.rc2196407775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423433#discussion_r2196679832
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-tr-extractor/package.nix b/pkgs/by-name/sl/slint-tr-extractor/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-JZXysmL96jJqVngwMzSpfFKChBFutXOEvvu1tSFdwxI";
> +  };
> +  cargoHash = "sha256-98LCSjRVrBmS25dc4gDTNWO1mDKjlPq6XPnjFPMho3U=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

No need to comment, we still get notified when you push
