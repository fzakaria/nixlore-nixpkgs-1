From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intervals: init at 0.9.2
Date: Fri, 04 Jul 2025 16:51:10 +0000
Message-ID: <421622.rc2185778847@nixpkgs.nixlore.dev>
In-Reply-To: <421622.patch.d8fd2cb10f38@nixpkgs.nixlore.dev>
References: <421622@nixpkgs.nixlore.dev> <421622.patch.d8fd2cb10f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421622#discussion_r2185778847
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intervals/default.nix b/pkgs/development/python-modules/intervals/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  infinity,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "intervals";
> +  version = "0.9.2";
> +

Still `pyproject = true;`
