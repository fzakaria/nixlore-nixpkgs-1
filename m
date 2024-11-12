From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytmx: 3.31 -> 3.32
Date: Tue, 12 Nov 2024 07:26:48 +0000
Message-ID: <288668.rc1837597130@nixpkgs.nixlore.dev>
In-Reply-To: <288668.rc1837272425@nixpkgs.nixlore.dev>
References: <288668@nixpkgs.nixlore.dev> <288668.rc1837272425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288668#discussion_r1837597130
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -7,22 +7,30 @@
> [...]
> +    hash = "sha256-zRrMk812gAZoCAeYq4Uz/1RwJ0lJc7szyZ3IQDYZOd4=";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
>    propagatedBuildInputs = [

Thanks.
