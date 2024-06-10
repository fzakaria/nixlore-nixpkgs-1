From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Mon, 10 Jun 2024 08:10:39 +0000
Message-ID: <303669.rc1632789841@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1623661368@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1623661368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1632789841
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,32 +1,98 @@
> [...]
> +        platforms = platforms.linux ++ platforms.windows;
> +        maintainers = with maintainers; [ FirelightFlagboy ];
> +      };
> +
> +      nativeCheckInputs = [ pytest ];
> +      propagatedBuildInputs = [ setuptools ];
> +
> +      pythonImportsCheck = [ "plover_stroke" ];

done for all packages
