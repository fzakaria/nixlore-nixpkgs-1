From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mufetch: init at 0.1.1
Date: Tue, 01 Jul 2025 08:30:23 +0000
Message-ID: <421425.rc2176820596@nixpkgs.nixlore.dev>
In-Reply-To: <421425.patch.327ec54b4839@nixpkgs.nixlore.dev>
References: <421425@nixpkgs.nixlore.dev> <421425.patch.327ec54b4839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421425#discussion_r2176820596
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mufetch/package.nix b/pkgs/by-name/mu/mufetch/package.nix
> @@ -0,0 +1,39 @@
> +{ 
> +  lib, 
> +  buildGoModule, 
> +  fetchFromGitHub, 
> +  versionCheckHook,

Ah, trailing spaces, that's why CI's complaining. Format the file
