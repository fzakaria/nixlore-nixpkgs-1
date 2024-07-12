From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Fri, 12 Jul 2024 13:12:19 +0000
Message-ID: <324444.rc1675867455@nixpkgs.nixlore.dev>
In-Reply-To: <324444.rc1675769087@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.rc1675769087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1675867455
X-GitHub-Login: JohnRTitor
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

Fair enough, though there are way lengthy package definitions.

Might be a good idea to automate the updating at some point.
