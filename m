From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 23:21:05 +0000
Message-ID: <383214.rc1985836235@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.b2bb4944104b@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.b2bb4944104b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985836235
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/default.nix b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ];
> +
> +    inherit valuesArray valuesMap;
> +    inherit expectedArray expectedMap;
> +
> +    inherit script;
> +
> +    buildCommandPath = ./build-command.sh;

this replaces the generic build function with whatever is at this path
