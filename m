From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unicodeit: init at 0.7.5
Date: Thu, 12 Sep 2024 17:25:14 +0000
Message-ID: <341370.rc1757287777@nixpkgs.nixlore.dev>
In-Reply-To: <341370.patch.ecc374f1c892@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev> <341370.patch.ecc374f1c892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370#discussion_r1757287777
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-NeR3fGDbOzwyq85Sep9KuUiARCvefN6l5xcb8D/ntHE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      # Defines a CLI entry point, so `setuptools` generates an `unicodeit` executable
> +      url = "https://github.com/svenkreiss/unicodeit/pull/79.patch";

As this pull request is stil open and might change, please reference a commit instead of the pull request
