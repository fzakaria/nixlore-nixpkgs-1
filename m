From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 17:53:29 +0000
Message-ID: <354645.rc1837022048@nixpkgs.nixlore.dev>
In-Reply-To: <354645.rc1836726940@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.rc1836726940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837022048
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
> +    with darwin.apple_sdk.frameworks;
> +    [
> +      Security
> +      SystemConfiguration
> +    ]
> +  );

You are correct.
