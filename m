From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Wed, 25 Dec 2024 18:31:55 +0000
Message-ID: <368124.rc1897446096@nixpkgs.nixlore.dev>
In-Reply-To: <368124.r2522647504@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.r2522647504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1897446096
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/upcloud-cli/default.nix b/pkgs/tools/admin/upcloud-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "upcloud-cli";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0hXqqLqZLX9zkRk6/sOh3/w+v5piuAV1277Nk6w1i6s=";
> +  };
> +
> +  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";
> +
> +  doCheck = false;

Please enable tests and only disable the ones that reach Internet
