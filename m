From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Tue, 13 May 2025 12:46:10 +0000
Message-ID: <400046.rc2086736283@nixpkgs.nixlore.dev>
In-Reply-To: <400046.rc2086516850@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.rc2086516850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2086736283
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "x2gokdriveclient";
> +  version = "0.0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";

I think i need some more experience to understand the implications but I will trust you on this. Applied
