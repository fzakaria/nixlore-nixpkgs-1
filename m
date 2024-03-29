From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Fri, 29 Mar 2024 08:08:44 +0000
Message-ID: <291422.rc1544211301@nixpkgs.nixlore.dev>
In-Reply-To: <291422.rc1542160128@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.rc1542160128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1544211301
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpy-cli/package.nix b/pkgs/by-name/ht/httpy-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    colorama
> +    pygments
> +    requests
> +    urllib3
> +  ];
> +

this was a mistake I added it !
