From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: support bang_olufsen component
Date: Mon, 29 Jul 2024 20:49:24 +0000
Message-ID: <330929.rc1695893635@nixpkgs.nixlore.dev>
In-Reply-To: <330929.rc1695876989@nixpkgs.nixlore.dev>
References: <330929@nixpkgs.nixlore.dev> <330929.rc1695876989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330929#discussion_r1695893635
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozart-api/default.nix b/pkgs/development/python-modules/mozart-api/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # Package has no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "mozart_api" ];
> +
> +  meta = {

Done!
