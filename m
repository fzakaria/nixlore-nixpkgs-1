From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Thu, 09 Jan 2025 18:25:25 +0000
Message-ID: <354190.rc1909267336@nixpkgs.nixlore.dev>
In-Reply-To: <354190.rc1850821304@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.rc1850821304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r1909267336
X-GitHub-Login: Kek5chen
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

Ah now I understand the question. Yea those aren’t necessary for building when not adding the features.
