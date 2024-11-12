From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rstudio cranberry hibiscus
Date: Tue, 12 Nov 2024 06:29:50 +0000
Message-ID: <355089.rc1837546298@nixpkgs.nixlore.dev>
In-Reply-To: <355089.rc1837151604@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev> <355089.rc1837151604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089#discussion_r1837546298
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -27,7 +27,7 @@
>  , yaml-cpp
>  , soci
>  , postgresql
> -, nodejs
> +, nodejs_20

If 20 is available we may as well use it and try to match the upstream build process to minimise unexpected behaviours.
