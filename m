From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Fri, 17 Jan 2025 06:26:55 +0000
Message-ID: <374461.rc1919622772@nixpkgs.nixlore.dev>
In-Reply-To: <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r1919622772
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  version = "4.30.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    inherit pname;
> +    owner = "pypdfium2-team";
> +    repo = "pypdfium2";
> +    rev = version;

Use tag
