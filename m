From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbom4python: init at 0.12.1
Date: Fri, 31 Jan 2025 15:47:52 +0000
Message-ID: <378227.rc1937519166@nixpkgs.nixlore.dev>
In-Reply-To: <378227.rc1937500389@nixpkgs.nixlore.dev>
References: <378227@nixpkgs.nixlore.dev> <378227.rc1937500389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378227#discussion_r1937519166
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sbom2dot/default.nix b/pkgs/development/python-modules/sbom2dot/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "sbom2dot";
> +  version = "0.3.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "anthonyharrison";
> +    repo = "sbom2dot";
> +    rev = "v${version}";

Oh a miss, fixed! Thank you!
