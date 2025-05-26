From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Mon, 26 May 2025 17:01:37 +0000
Message-ID: <394871.rc2107659756@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104339326@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104339326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2107659756
X-GitHub-Login: qbisi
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

It's just-in-time to bump your version to support system kassert/kagen when kassert/kagen is available in nixpkgs.
For now, a patch is enough.
