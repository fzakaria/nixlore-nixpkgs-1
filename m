From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Wed, 21 Aug 2024 01:34:29 +0000
Message-ID: <335188.rc1724170169@nixpkgs.nixlore.dev>
In-Reply-To: <335188.rc1724137428@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.rc1724137428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1724170169
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +          Light = "sha256-irYZLu8E1VttcUXQ+7XfUKxKyT1MbesG/b03qRBubac=";
> +          Red = "sha256-NWkWHTMbC6/AD5P19d65F3sTqxD+5ZLmtsN/5ljFMAM=";
> +        }
> +        .${variant};
> +    }
> +  ) variants;
> +
> +  sourceRoot = ".";

Really? I'm pretty sure I made a package with `srcs` without setting `sourceRoot`, and nothing bad happened.


https://github.com/NixOS/nixpkgs/pull/311463/files#diff-9142932a559ca73958acafa0a6aac853e9347800d10bf95db3e63b9c8e4b6434
