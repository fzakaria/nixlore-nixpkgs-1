From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: init at 1.8.1
Date: Sat, 09 Nov 2024 21:58:22 +0000
Message-ID: <348118.rc1835534473@nixpkgs.nixlore.dev>
In-Reply-To: <348118.rc1835404141@nixpkgs.nixlore.dev>
References: <348118@nixpkgs.nixlore.dev> <348118.rc1835404141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348118#discussion_r1835534473
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    nodejs
> +    npmHooks.npmConfigHook
> +    pkg-config
> +  ];
> +
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenv.isLinux [

good catch! I copied this from the tauri example iirc so it should probably be updated
