From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Sat, 26 Jul 2025 13:59:44 +0000
Message-ID: <425503.rc2232975675@nixpkgs.nixlore.dev>
In-Reply-To: <425503.rc2232947870@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev> <425503.rc2232947870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#discussion_r2232975675
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  playwright-driver,
> +}:
> +buildPythonPackage rec {
> +  pname = "robotframework-browser";
> +  version = "19.6.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";

What do you mean? Python 9 is not packaged anymore? In any case isn't it good to keep it for semantic reasons?
