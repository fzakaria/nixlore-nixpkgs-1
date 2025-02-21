From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.guidance: fix
Date: Fri, 21 Feb 2025 15:26:20 +0000
Message-ID: <383617.rc1965680107@nixpkgs.nixlore.dev>
In-Reply-To: <383617.rc1965664507@nixpkgs.nixlore.dev>
References: <383617@nixpkgs.nixlore.dev> <383617.rc1965664507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383617#discussion_r1965680107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidance-stitch/default.nix b/pkgs/development/python-modules/guidance-stitch/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pytest-cov-stub
> +    pytestCheckHook
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
> +    description = "A guidance language for controlling large language models";

Oops, missed this one thanks.
