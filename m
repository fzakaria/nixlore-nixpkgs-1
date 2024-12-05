From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Thu, 05 Dec 2024 15:05:48 +0000
Message-ID: <343340.rc1871549064@nixpkgs.nixlore.dev>
In-Reply-To: <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1871549064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "qhexedit2";
> +  version = "0.8.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "Simsys";
> +    repo = "qhexedit2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +  };

Not sure why you downgraded to 0.8.9 again instead of unstable. Using unstable with a commit on the repo's master branch is fine. Only the **patch** from the PR was not.

In any case: We're missing a hash here, no?
