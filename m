From: "x71c9" <x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Wed, 23 Jul 2025 19:18:55 +0000
Message-ID: <420955.rc2226439893@nixpkgs.nixlore.dev>
In-Reply-To: <420955.rc2226084666@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.rc2226084666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2226439893
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  installShellFiles,

What do you mean is not needed? I need to import them otherwise I get undefined variables, no?
I removed only `installShellFiles`.
