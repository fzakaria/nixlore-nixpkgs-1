From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Thu, 09 May 2024 23:05:05 +0000
Message-ID: <305316.rc1596076254@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1596076254
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,122 @@
> [...]
> +      version = "3.0.40";
> +      hash = "sha256-o3HAa7HWbNSZ/s1wjlDAtq4ArLqYIrozxYbi8W0bc54=";
> +    };
> +  });
> +
> +  argset = {
> +    pname = "xonsh";
> +    version = "0.15.1";

Xonsh 0.16.0 has been out for about 2 weeks now.

Note, `requests` needs to be added to nativeCheckInputs, with 0.16.0
