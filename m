From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uv-dynamic-versioning: init at 0.4.0
Date: Fri, 31 Jan 2025 17:26:32 +0000
Message-ID: <378054.rc1937645347@nixpkgs.nixlore.dev>
In-Reply-To: <378054.rc1937642358@nixpkgs.nixlore.dev>
References: <378054@nixpkgs.nixlore.dev> <378054.rc1937642358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378054#discussion_r1937645347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ninoseki";
> +    repo = "uv-dynamic-versioning";
> +    tag = "v${version}";
> +    hash = "sha256-5pc05yazeHyQvmNk0uy6XkLrmX4ZQF6Lj7fDDtVcpu4=";
> +    # Tests perform mock operations on the local repo
> +    leaveDotGit = true;

Better indeed.
