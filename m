From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highctidh: init at 1.0.2025051200
Date: Sun, 30 Mar 2025 20:13:51 +0000
Message-ID: <394284.rc2020242904@nixpkgs.nixlore.dev>
In-Reply-To: <394284@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284#discussion_r2020242904
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highctidh/default.nix b/pkgs/development/libraries/highctidh/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/vula/highctidh.git";
> +    rev = "v${version}";
> +    hash = "sha256-UStNvXnaFLxL9aiMtxAKB8IbC0qnB6Pw+BObtG1XGKg=";
> +  };
> +in
> +stdenv.mkDerivation {

Please use the `(finalAttrs:` pattern for easier overriding.
