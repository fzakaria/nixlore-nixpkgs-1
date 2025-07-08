From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 08 Jul 2025 14:57:38 +0000
Message-ID: <421352.rc2192757935@nixpkgs.nixlore.dev>
In-Reply-To: <421352.patch.7d3feb1b6a42@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev> <421352.patch.7d3feb1b6a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#discussion_r2192757935
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kurve/package.nix b/pkgs/by-name/ku/kurve/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "0.4.0";
> +  dontWrapQtApps = true;
> +
> +  buildInputs = [
> +    cava
> +    qt6.qtwebsockets
> +    pythonEnv
> +  ];

```suggestion

```
Not needed, they're not used in linking
