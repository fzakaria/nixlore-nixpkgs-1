From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Fri, 01 Aug 2025 23:55:21 +0000
Message-ID: <421159.rc2249022280@nixpkgs.nixlore.dev>
In-Reply-To: <421159.rc2248993152@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.rc2248993152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2249022280
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    fmt
> +    catch2
> +    cxxopts
> +  ];
> +

Done and tested 👍
