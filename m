From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sun, 07 Apr 2024 07:33:28 +0000
Message-ID: <302136.rc1554836300@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1554836300
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,67 @@
> +{ stdenvNoCC
> +, lib
> +, fetchzip
> +, php83

I'm wondering whether to change this to `phpPackage ? php83` and make this overridable. Thoughts?
