From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Tue, 27 May 2025 12:16:43 +0000
Message-ID: <394871.rc2109029628@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104339326@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104339326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2109029628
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

I've committed the GTest fix, but applying it requires kaminpar v3.5.1, which is the latest version available. Would it be okay if I update the kaminpar version to v3.5.1 in this PR and adjust the commit message and PR title to reflect that change?
