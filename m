From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{everett,comet-ml,cometx}: init at {3.4.0,3.49.11,2.3.1}
Date: Thu, 26 Jun 2025 09:06:29 +0000
Message-ID: <419869.rc2168582461@nixpkgs.nixlore.dev>
In-Reply-To: <419869.rc2168004124@nixpkgs.nixlore.dev>
References: <419869@nixpkgs.nixlore.dev> <419869.rc2168004124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419869#discussion_r2168582461
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    wrapt
> +    wurlitzer
> +  ];
> +
> +  pythonImportsCheck = [ "comet_ml" ];
> +
> +  meta = {
> +    description = "Comet enables data scientists and teams to track, compare, explain and optimize experiments and models across the model’s entire lifecycle";

Thanks! Sorry for letting these slip through.
