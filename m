From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 00:44:08 +0000
Message-ID: <414584.rc2134875447@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134875447
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  buildNpmPackage,
> +  pkgs,
> +}:
> +
> +let
> +  quintVersion = "0.25.1";
> +  apalacheVersion = "0.47.2";
> +  evaluatorVersion = "0.2.0";

Sorry, I don't understand this one. I need them in the `let` statement as they are all used in the let definitions
