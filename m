From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 27 Jun 2025 08:11:02 +0000
Message-ID: <420437.rc2171157570@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.21200da9439d@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.21200da9439d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2171157570
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezodf/default.nix b/pkgs/development/python-modules/ezodf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "ezodf";
> +  version = "0.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "T0ha";
> +    repo = "ezodf";
> +    rev = version;

Same.
