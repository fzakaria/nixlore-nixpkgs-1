From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: init at 0.9.0
Date: Thu, 13 Jun 2024 03:07:54 +0000
Message-ID: <317010.rc1637439286@nixpkgs.nixlore.dev>
In-Reply-To: <317010.rc1637403834@nixpkgs.nixlore.dev>
References: <317010@nixpkgs.nixlore.dev> <317010.rc1637403834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317010#discussion_r1637439286
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Library for saving/loading, sharing, and deploying scikit-learn based models";
> +    homepage = "https://skops.readthedocs.io/en/stable";
> +    changelog = "https://github.com/skops-dev/skops/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bcdarwin ];
> +  };

Added.
