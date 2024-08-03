From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Sat, 03 Aug 2024 12:07:40 +0000
Message-ID: <328635.rc1702728300@nixpkgs.nixlore.dev>
In-Reply-To: <328635.rc1702427110@nixpkgs.nixlore.dev>
References: <328635@nixpkgs.nixlore.dev> <328635.rc1702427110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328635#discussion_r1702728300
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wl-restart";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ferdi265";
> +    repo = "wl-restart";
> +    rev = "v0.2.0";

i feel like this is a bad idea because the hash doesnt get updated
see: https://github.com/NixOS/nixpkgs/issues/310373
