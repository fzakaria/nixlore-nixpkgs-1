From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Tue, 24 Sep 2024 17:03:12 +0000
Message-ID: <342487.rc1773726968@nixpkgs.nixlore.dev>
In-Reply-To: <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1773726968
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "achristmascarl";
> +    repo = "rainfrog";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-3B56081ZiQPVFAheea2c7h2hQyruWI/q2crb4temVZc=";
> +  };
> +
> +  cargoHash = "sha256-rO9tSgtO9q1ad0lzD8aINZhDupR5Q27ZPZPX/S7BM+I=";
> +

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.SystemConfiguration
  ];

```
