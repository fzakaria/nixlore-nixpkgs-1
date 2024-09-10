From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: added thrift language server 0.2.1
Date: Tue, 10 Sep 2024 07:27:01 +0000
Message-ID: <340773.rc1751409300@nixpkgs.nixlore.dev>
In-Reply-To: <340773.patch.96c7a1115016@nixpkgs.nixlore.dev>
References: <340773@nixpkgs.nixlore.dev> <340773.patch.96c7a1115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340773#discussion_r1751409300
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "joyme123";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Qib/xbTQiR0VpHsCOt5HGkbytaQ0GSCqaHVYFNPYGVs=";
> +  };
> +
> +  vendorHash = "sha256-YoZ2dku84065Ygh9XU6dOwmCkuwX0r8a0Oo8c1HPsS4=";
> +

Consider adding linker flags to strip debug symbols

```suggestion

  ldflags = [
    "-s"
    "-w"
  ];

```
