From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syspower: init at 0-unstable-2024-12-12
Date: Tue, 10 Dec 2024 01:33:27 +0000
Message-ID: <363716.rc1877037567@nixpkgs.nixlore.dev>
In-Reply-To: <363716.rc1876911690@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev> <363716.rc1876911690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716#discussion_r1877037567
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    gtk4-layer-shell
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +

What is `placeholder` here?
