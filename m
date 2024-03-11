From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 08:40:23 +0000
Message-ID: <291176.rc1519323104@nixpkgs.nixlore.dev>
In-Reply-To: <291176.rc1519054301@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.rc1519054301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519323104
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      ];
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Find the latest release version of an arbitrary project";
> +    homepage = "https://github.com/dvershinin/lastversion";
> +    changelog = "https://github.com/dvershinin/lastversion/blob/master/CHANGELOG.md";

I heard years ago that `meta` attributes should be independent to the `version` attribute. Things have changed since then.
