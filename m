From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sat, 22 Feb 2025 16:13:40 +0000
Message-ID: <382608.rc1966547450@nixpkgs.nixlore.dev>
In-Reply-To: <382608.rc1957419006@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.rc1957419006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r1966547450
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "gotify";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "d-k-bo";
> +    repo = "python-gotify";
> +    rev = "v${version}";

Ok, I just done it in the new version. But why is tag prefered over rev here (I don't know the difference between the 2) ?
