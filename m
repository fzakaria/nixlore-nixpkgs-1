From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 11:59:31 +0000
Message-ID: <313774.rc1611569227@nixpkgs.nixlore.dev>
In-Reply-To: <313774.rc1611073718@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.rc1611073718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1611569227
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "Amber";
> +    rev = version;
> +    hash = "sha256-VSlLPgoi+KPnUQJEb6m0VZQVs1zkxEnfqs3fAp8m1o4=";
> +  };
> +
> +  cargoHash = "sha256-NzcyX/1yeFcI80pNxx/OTkaI82qyQFJW8U0vPbqSU7g=";
> +
> +  nativeBuildInputs = [ bc bash ];

Moved it to nativeCheckInputs
