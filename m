From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Mon, 23 Jun 2025 10:04:01 +0000
Message-ID: <398620.rc2161218165@nixpkgs.nixlore.dev>
In-Reply-To: <398620.patch.e449c6cd90b6@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev> <398620.patch.e449c6cd90b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#discussion_r2161218165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -59,6 +62,8 @@ python3Packages.buildPythonApplication rec {
>      patch
>    ];
>  
> +  propagatedBuildInputs = with python3Packages; lib.singleton buildstream-plugins;

Why it's not in `dependencies`?
