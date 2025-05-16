From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Fri, 16 May 2025 13:16:05 +0000
Message-ID: <400046.rc2093031094@nixpkgs.nixlore.dev>
In-Reply-To: <400046.rc2089713579@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.rc2089713579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2093031094
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qtbase,
> +  qtx11extras,
> +  qttools,
> +  zlib,
> +  gnumake,
> +}:
> +
> +stdenv.mkDerivation rec {

recommendation applied.
