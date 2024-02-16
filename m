From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.pandantic: init at 0.3.0
Date: Fri, 16 Feb 2024 10:18:43 +0000
Message-ID: <289147.rc1492246792@nixpkgs.nixlore.dev>
In-Reply-To: <289147@nixpkgs.nixlore.dev>
References: <289147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289147#discussion_r1492246792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pandantic"
> +  ];
> +
> +  disabledTests  = [
> +    "test_read_with_lxml_dtype_backend"

For the future it will help if there is a comments about the failure or a link to the upstream issue.
