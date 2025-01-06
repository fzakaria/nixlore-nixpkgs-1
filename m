From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Mon, 06 Jan 2025 15:12:07 +0000
Message-ID: <325545.rc1904273400@nixpkgs.nixlore.dev>
In-Reply-To: <325545.rc1675662905@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.rc1675662905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1904273400
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-MnRUl6hDfl1NGcV2cXZO+WxVqWUD4TmhP+KkMEYVve8=";
> +  };
> +
> +  stop-words = python3Packages.buildPythonApplication rec {

This section should be removed as it's being packaged in https://github.com/NixOS/nixpkgs/pull/366134
