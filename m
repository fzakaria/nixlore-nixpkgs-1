From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Wed, 12 Aug 2026 07:48:16 +0000
Message-ID: <417565.rc3764528445@nixpkgs.nixlore.dev>
In-Reply-To: <417565.rc3753700078@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.rc3753700078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r3764528445
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-toolbox/package.nix b/pkgs/by-name/mc/mcp-toolbox/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  # some tests (e.g. valkey_test.go) require network access/a valkey database

now only the tests that need a live DB are disabled.
