From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Fri, 12 Jul 2024 13:23:55 +0000
Message-ID: <324444.rc1675906870@nixpkgs.nixlore.dev>
In-Reply-To: <324444.rc1675769087@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.rc1675769087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1675906870
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation/sources.nix b/pkgs/by-name/em/emulationstation/sources.nix
> @@ -0,0 +1,21 @@
> +{
> +  fetchFromGitHub,
> +}:
> +
> +{
> +  emulationstation = let

Yes, I know. Arcan uses four fetches afaicr.
