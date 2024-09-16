From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Mon, 16 Sep 2024 23:37:13 +0000
Message-ID: <331750.rc1762084271@nixpkgs.nixlore.dev>
In-Reply-To: <331750.rc1756846092@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.rc1756846092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1762084271
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_0/package.nix b/pkgs/by-name/ne/netbox_4_0/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      # for the S3 data source backend
> +      boto3
> +      # for Git data source backend
> +      dulwich
> +      # for error reporting
> +      sentry-sdk
> +    ])

Good catch! I've added it through `social-auth-core.passthru.optional-dependencies.openidconnect`
