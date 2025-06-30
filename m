From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: init at 2.4.1.
Date: Mon, 30 Jun 2025 17:30:00 +0000
Message-ID: <421298.rc2175570391@nixpkgs.nixlore.dev>
In-Reply-To: <421298.patch.6f7f67951f43@nixpkgs.nixlore.dev>
References: <421298@nixpkgs.nixlore.dev> <421298.patch.6f7f67951f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421298#discussion_r2175570391
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "apsw"
> +    "symbolic"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "blint"
> +  ];
> +

btw, no versionCheckHook because there isn't a version output in help and there is no `--version`
