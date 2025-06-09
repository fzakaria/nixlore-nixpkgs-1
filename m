From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.botocore: 1.38.9 -> 1.38.32
Date: Mon, 09 Jun 2025 04:50:41 +0000
Message-ID: <415166.rc2135024931@nixpkgs.nixlore.dev>
In-Reply-To: <415166.rc2134945846@nixpkgs.nixlore.dev>
References: <415166@nixpkgs.nixlore.dev> <415166.rc2134945846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415166#discussion_r2135024931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -14,14 +14,14 @@ let
>      pname = "awscli";
>      # N.B: if you change this, change botocore and boto3 to a matching version too
>      # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
> -    version = "1.40.8";
> +    version = "2.27.31";

Oops.
