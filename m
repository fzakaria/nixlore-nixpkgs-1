From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshelter: init at 0.18
Date: Thu, 27 Jun 2024 14:55:41 +0000
Message-ID: <322934.rc1657294928@nixpkgs.nixlore.dev>
In-Reply-To: <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev> <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934#discussion_r1657294928
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jshelter/package.nix b/pkgs/by-name/js/jshelter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ipv4csv = fetchurl {
> +    url = "https://www.iana.org/assignments/locally-served-dns-zones/ipv4.csv";
> +    hash = "sha256-NYsxbG0WecF0+BO7hFlgmAACtDfL8P5PB556Z8iarms=";
> +  };
> +  ipv6csv = fetchurl {
> +    url = "https://www.iana.org/assignments/locally-served-dns-zones/ipv6.csv";
> +    hash = "sha256-9ImunHzGKDZACTknDe86EwUHZv2DS1g9U+ofDC3Pa20=";
> +  };

Note that these are not versioned; however, there seems to have been no change to them since 2022-11-07.
