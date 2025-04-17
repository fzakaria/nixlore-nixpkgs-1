From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-notifications: refactor
Date: Thu, 17 Apr 2025 18:28:31 +0000
Message-ID: <397800.rc2049460062@nixpkgs.nixlore.dev>
In-Reply-To: <397800.rc2039039489@nixpkgs.nixlore.dev>
References: <397800@nixpkgs.nixlore.dev> <397800.rc2039039489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397800#discussion_r2049460062
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
> @@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    dontUseJustBuild = true;
> +  dontUseJustCheck = true;

Done
