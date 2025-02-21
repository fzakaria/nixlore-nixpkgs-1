From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longcat: init at 0.0.12
Date: Fri, 21 Feb 2025 02:55:09 +0000
Message-ID: <380813.rc1964703913@nixpkgs.nixlore.dev>
In-Reply-To: <380813.patch.6b6f42746b5c@nixpkgs.nixlore.dev>
References: <380813@nixpkgs.nixlore.dev> <380813.patch.6b6f42746b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380813#discussion_r1964703913
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/longcat/package.nix b/pkgs/by-name/lo/longcat/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "mattn";
> +    repo = "longcat";
> +    tag = "v${version}";
> +    hash = "sha256-MiUkI7qCN/rDJUkBCyET19CH4iYnl1HwKjRZD2dCTVM=";
> +  };
> +
> +  vendorHash = "sha256-ka58YOoyBKLX8Z9ak2+rERXsY3rPUaOanfIFErCJCdE=";
> +

add nix-update-script
