From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haralyzer: init at 2.4.1
Date: Wed, 18 Feb 2026 04:16:47 +0000
Message-ID: <340315.rc2820265433@nixpkgs.nixlore.dev>
In-Reply-To: <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
References: <340315@nixpkgs.nixlore.dev> <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340315#discussion_r2820265433
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haralyzer/default.nix b/pkgs/development/python-modules/haralyzer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    python-dateutil
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/haralyzer/haralyzer/releases/tag/${version}";

https://github.com/haralyzer/haralyzer/blob/master/HISTORY.rst
