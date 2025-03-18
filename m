From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Tue, 18 Mar 2025 19:49:25 +0000
Message-ID: <390482.rc2001878616@nixpkgs.nixlore.dev>
In-Reply-To: <390482.rc2001748735@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev> <390482.rc2001748735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r2001878616
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/darwin.nix b/pkgs/by-name/ha/hamrs-pro/darwin.nix
> @@ -0,0 +1,40 @@
> [...]
> +        url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${finalAttrs.version}-mac-arm64.dmg";
> +        hash = "sha256-H46z4V9lo+n/pZzna7KIiYxQBqTlZULitQrFEEMFDvo=";
> +      })
> +    else
> +      (fetchurl {
> +        url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${finalAttrs.version}-mac-x64.dmg";
> +        hash = "sha256-KtrXF47AwVAUXYk1Wu2aKMTXENv7q9JBb86Oy+UHQYY=";
> +      });

It works, though. It is pretty easy to read too.
