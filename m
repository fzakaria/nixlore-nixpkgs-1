From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Wed, 21 May 2025 01:11:07 +0000
Message-ID: <409244.rc2099111462@nixpkgs.nixlore.dev>
In-Reply-To: <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2099111462
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-VqkQD5IOpeAtLu40+aorb3yO19yfpTX8kjakfjhmMqs=";
> +  };
> +
> +  propagatedBuildInputs = [ pymupdf ];
> +
> +  pythonImportsCheck = [ "pymupdf4llm" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times, please
