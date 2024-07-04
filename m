From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Thu, 04 Jul 2024 19:46:56 +0000
Message-ID: <287858.rc1666029657@nixpkgs.nixlore.dev>
In-Reply-To: <287858.rc1665444084@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.rc1665444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1666029657
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [ ]
> +    ++ lib.optional gnomeSupport "gnome"
> +    ++ lib.optional kwinSupport "kwin_window";
> +

Why remove this?
