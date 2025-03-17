From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: 0.16.0 -> 0.17.0
Date: Mon, 17 Mar 2025 06:59:46 +0000
Message-ID: <390536.rc1998058757@nixpkgs.nixlore.dev>
In-Reply-To: <390536.patch.39b360abb94c@nixpkgs.nixlore.dev>
References: <390536@nixpkgs.nixlore.dev> <390536.patch.39b360abb94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390536#discussion_r1998058757
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-outdated/default.nix b/pkgs/development/tools/rust/cargo-outdated/default.nix
> @@ -1,40 +1,27 @@
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      curl
> -      CoreFoundation
> -      CoreServices
> -      Security
> -      SystemConfiguration
> -    ];
> +  buildInputs = [ openssl ];

Is this no longer required on darwin? :eyes:
