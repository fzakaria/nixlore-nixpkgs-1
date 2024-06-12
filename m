From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flite: refactor & modernize
Date: Wed, 12 Jun 2024 11:40:20 +0000
Message-ID: <318370.rc1636313403@nixpkgs.nixlore.dev>
In-Reply-To: <318370.patch.995a987f3cab@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev> <318370.patch.995a987f3cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370#discussion_r1636313403
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      command = "flite --help";
> +      package = finalAttrs.finalPackage;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Small, fast run-time speech synthesis engine";
> +    homepage = "http://www.festvox.org/flite/";

Too bad the site does not offer https :/
