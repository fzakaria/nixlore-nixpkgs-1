From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Sat, 29 Mar 2025 12:59:37 +0000
Message-ID: <387127.rc2019792425@nixpkgs.nixlore.dev>
In-Reply-To: <387127.rc2017761007@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.rc2017761007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2019792425
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkgs,

I didn't know that was possible. Done!
