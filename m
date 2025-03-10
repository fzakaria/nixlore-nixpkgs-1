From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 10 Mar 2025 01:57:46 +0000
Message-ID: <355111.rc1986504665@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1902929885@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1902929885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1986504665
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  meta = {
> +    description = "Contains a set of utilities for managing elastic network interfaces on Amazon EC2";
> +    homepage = "https://github.com/amazonlinux/amazon-ec2-net-utils";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;
> +    # TODO: Find maintainer(s).
> +    maintainers = with lib.maintainers; [ ];

I think it's mostly for runtime ENI changes.

I'll bump to 2.5.4 and update the maintainers.
