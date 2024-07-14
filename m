From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: split outputs; modernize
Date: Sun, 14 Jul 2024 22:06:52 +0000
Message-ID: <326390.rc1677213241@nixpkgs.nixlore.dev>
In-Reply-To: <326390.rc1677200188@nixpkgs.nixlore.dev>
References: <326390@nixpkgs.nixlore.dev> <326390.rc1677200188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326390#discussion_r1677213241
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qpdf/default.nix b/pkgs/development/libraries/qpdf/default.nix
> @@ -11,20 +11,31 @@
> [...]
> +    "dev"
> +    "doc"
> +    "lib"
> +    "man"
> +    "out"
> +  ];
> +
> +  nativeBuildInputs = [ cmake perl versionCheckHook ];

I remember reading this when you first reviewed but then I completely forgot 🤦🏻
Fixed!
