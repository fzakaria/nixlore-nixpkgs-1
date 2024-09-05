From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desed: init at 1.2.1
Date: Thu, 05 Sep 2024 12:35:06 +0000
Message-ID: <339759.rc1745412997@nixpkgs.nixlore.dev>
In-Reply-To: <339759.patch.a52dac7c2ffe@nixpkgs.nixlore.dev>
References: <339759@nixpkgs.nixlore.dev> <339759.patch.a52dac7c2ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339759#discussion_r1745412997
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ./cargo-lock.patch
> +  ];
> +
> +  cargoHash = "sha256-kgDtoSkFzVxUDjobduvJwvRdaL6Q1R2T9cJD1a+rpk4=";
> +
> +  meta = {
> +    description = "Debugger for Sed: demystify and debug your sed scripts, from comfort of your terminal. ";
> +    homepage = "https://github.com/SoptikHa2/desed";

changelog
