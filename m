From: "asauzeau" <asauzeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fleet: 4.67.1 -> 4.67.2, fleetctl: 4.67.1 -> 4.67.2 and keep in sync with fleet
Date: Wed, 30 Apr 2025 19:06:03 +0000
Message-ID: <402876.rc2069290732@nixpkgs.nixlore.dev>
In-Reply-To: <402876.patch.e1b2c7837871@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev> <402876.patch.e1b2c7837871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876#discussion_r2069290732
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
> @@ -1,49 +1,46 @@
>  {
>    lib,
>    buildGoModule,
> +  fleet,
>    fetchFromGitHub,

I think it's no longer necessary to include fetchFromGithub after your modifications.
