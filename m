From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.open-hypergraphs: init at 0.1.2
Date: Thu, 13 Feb 2025 03:36:06 +0000
Message-ID: <380798.rc1953738667@nixpkgs.nixlore.dev>
In-Reply-To: <380798.rc1950141667@nixpkgs.nixlore.dev>
References: <380798@nixpkgs.nixlore.dev> <380798.rc1950141667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380798#discussion_r1953738667
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-hypergraphs/default.nix b/pkgs/development/python-modules/open-hypergraphs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "open_hypergraphs"
> +  ];
> +
> +  meta = {
> +    description = "An implementation of open hypergraphs for string diagrams";

Take a look at this: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description

Moreso that it beings with a preposition
