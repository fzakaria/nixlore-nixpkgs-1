From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahconsole: init at 0.1.3
Date: Mon, 12 Aug 2024 09:11:28 +0000
Message-ID: <333748.rc1713408091@nixpkgs.nixlore.dev>
In-Reply-To: <333748.r2232428458@nixpkgs.nixlore.dev>
References: <333748@nixpkgs.nixlore.dev> <333748.r2232428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333748#discussion_r1713408091
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yeahconsole/default.nix b/pkgs/applications/misc/yeahconsole/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    libXrandr
> +  ];
> +
> +  preConfigure = ''
> +    sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" Makefile
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
