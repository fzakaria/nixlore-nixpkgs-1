From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/readeck + nixos/readeck: init
Date: Mon, 13 Jan 2025 09:52:26 +0000
Message-ID: <370354.rc1912923744@nixpkgs.nixlore.dev>
In-Reply-To: <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
References: <370354@nixpkgs.nixlore.dev> <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370354#discussion_r1912923744
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  npmDeps = fetchNpmDeps {
> +    src = "${src}/web";
> +    hash = "sha256-D9G1m8nChHNAlLKfhph4gJoV8aKA2le0dZtDHobotlU=";
> +  };
> +
> +  vendorHash = "sha256-MG1EuWTJ71uK5VIcZ5Rao52NeNd/ENPAmPI53xeQCWI=";
> +
> +  meta = with lib; {

With lib; can be easily removed here
