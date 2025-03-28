From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.50b0
Date: Fri, 28 Mar 2025 10:02:50 +0000
Message-ID: <379424.rc2018288392@nixpkgs.nixlore.dev>
In-Reply-To: <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
References: <379424@nixpkgs.nixlore.dev> <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379424#discussion_r2018288392
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10020,6 +10020,8 @@ self: super: with self; {
>  
>    opentelemetry-instrumentation-redis = callPackage ../development/python-modules/opentelemetry-instrumentation-redis { };
>  
> +  opentelemetry-instrumentation-sqlalchemy = callPackage ../development/python-modules/opentelemetry-instrumentation-sqlalchemy { };

There is a merge conflict on this line, please fix :)
