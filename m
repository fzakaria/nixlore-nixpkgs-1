From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Fri, 30 May 2025 16:03:10 +0000
Message-ID: <394871.rc2116190152@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104339326@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104339326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2116190152
X-GitHub-Login: dsalwasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  };
> +
> +  google-test-src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "googletest";
> +    rev = "5a37b517ad4ab6738556f0284c256cae1466c5b4";
> +    hash = "sha256-uwdRrw79be2N1bBILeVa6q/hzx8MXUG8dcR4DU/cskw=";
> +  };

Thanks! I've updated the PR to use kaminpar v3.5.1 and switched to system gtest via find_package. I've also opened a PR to update kaminpar to use system kassert and kagen. Once those packages are merged into nixpkgs, I will update the build.
