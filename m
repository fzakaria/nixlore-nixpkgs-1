From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sat, 09 Nov 2024 19:59:04 +0000
Message-ID: <326945.rc1835509788@nixpkgs.nixlore.dev>
In-Reply-To: <326945.rc1789057094@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev> <326945.rc1789057094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1835509788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    jwcrypto
> +    pyjwt
> +    six
> +    colorama
> +  ];
> +
> +  # no tests
> +  doCheck = false;

It is good to document why checks are disabled.
