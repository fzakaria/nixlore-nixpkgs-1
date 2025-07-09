From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oku: avoid optimizations
Date: Wed, 09 Jul 2025 08:15:10 +0000
Message-ID: <423716.rc2194370502@nixpkgs.nixlore.dev>
In-Reply-To: <423716.rc2194355867@nixpkgs.nixlore.dev>
References: <423716@nixpkgs.nixlore.dev> <423716.rc2194355867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423716#discussion_r2194370502
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
> @@ -25,6 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-utbey8DFXUWU6u2H2unNjCHE3/bwhPdrxAOApC+unGA=";
>    };
>  
> +  # Avoiding "Illegal instruction (core dumped)" for binary caches

Thanks! Applied your suggestion in https://github.com/NixOS/nixpkgs/pull/423716/commits/234af4161bc52dc9328eb4208bec13fc4790d693
