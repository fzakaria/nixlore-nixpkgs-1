From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.google-cloud-bigquery: 0.31.0 -> 0.33.0
Date: Wed, 21 May 2025 23:00:58 +0000
Message-ID: <409528.rc2101323860@nixpkgs.nixlore.dev>
In-Reply-To: <409528.rc2101319763@nixpkgs.nixlore.dev>
References: <409528@nixpkgs.nixlore.dev> <409528.rc2101319763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409528#discussion_r2101323860
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bigquery-magics/default.nix b/pkgs/development/python-modules/python-bigquery-magics/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "bigquery-magics";
> +  version = "0.10.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "python-bigquery-magics";
> +    rev = "v${version}";

Done
