From: "658060" <658060@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xgi: init at 0.10
Date: Wed, 30 Apr 2025 01:18:03 +0000
Message-ID: <400191.rc2067704670@nixpkgs.nixlore.dev>
In-Reply-To: <400191.rc2060971789@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev> <400191.rc2060971789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191#discussion_r2067704670
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  # propogating from matplotlib. see matplotlib/default.nix.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "xgi" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${
> +      builtins.replaceStrings [ "." ] [ "" ] version

Good catch, fixed. Thanks.
