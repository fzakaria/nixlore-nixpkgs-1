From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 09 Aug 2024 13:25:29 +0000
Message-ID: <317805.rc1711461665@nixpkgs.nixlore.dev>
In-Reply-To: <317805.rc1711442188@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.rc1711442188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1711461665
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-config/package.nix b/pkgs/by-name/le/leftwm-config/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leftwm";
> +    repo = "leftwm-config";
> +    rev = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
> +    hash = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
> +  };
> +
> +  cargoHash = "sha256-fiB8y4v1gc8d2gvqsgdQ4xHIjzrLxcqp8ybk09tOO8U";

On it!
