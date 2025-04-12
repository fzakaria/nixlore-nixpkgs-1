From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-notifications: refactor
Date: Sat, 12 Apr 2025 12:27:57 +0000
Message-ID: <397800.rc2040647328@nixpkgs.nixlore.dev>
In-Reply-To: <397800.rc2039039489@nixpkgs.nixlore.dev>
References: <397800@nixpkgs.nixlore.dev> <397800.rc2039039489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397800#discussion_r2040647328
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

> Yeah, a comment in the code would be best for this so that it's clear to future readers.

I don't really think this is necessary, many other COSMIC packages already have this same pattern, because of the same reason
