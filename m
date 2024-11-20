From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Wed, 20 Nov 2024 18:48:10 +0000
Message-ID: <354190.rc1850821304@nixpkgs.nixlore.dev>
In-Reply-To: <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r1850821304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -1,25 +1,79 @@
> [...]
> +    docbook5
> +    docbook-xsl-ns
> +    doxygen
> +    libxslt
> +    mm-common
> +    fop
> +    dblatex
> +  ];

The dependencies should be optional, too.
