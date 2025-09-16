From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stack-client: init at 5.3.1
Date: Tue, 16 Sep 2025 08:47:43 +0000
Message-ID: <381572.rc2351526277@nixpkgs.nixlore.dev>
In-Reply-To: <381572.patch.987f027294fb@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev> <381572.patch.987f027294fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572#discussion_r2351526277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
> @@ -6,18 +6,18 @@
> [...]
>      repo = "libre-graph-api-cpp-qt-client";
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
>    };
>  
> -  sourceRoot = "${src.name}/client";
> +  sourceRoot = "source/client";

Why change this?
