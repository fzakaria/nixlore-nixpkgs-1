From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Thu, 14 Nov 2024 03:06:17 +0000
Message-ID: <325545.rc1841499895@nixpkgs.nixlore.dev>
In-Reply-To: <325545.rc1841494398@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.rc1841494398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1841499895
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pyproject = true;
> +
> +  pythonRelaxDeps = [
> +    "setuptools"
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    poetry-core

done!
