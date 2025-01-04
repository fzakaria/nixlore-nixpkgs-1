From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Sat, 04 Jan 2025 10:40:36 +0000
Message-ID: <355111.rc1903069902@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1902929885@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1902929885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1903069902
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

@sielicki Do the EFA and ENA kernel modules need the networkd rules for full performance on networkd systems? If so, it probably would make more sense to have you and @arianvp maintain this since you two also maintain those kernel module packages.
