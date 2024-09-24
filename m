From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superhtml: init at 0.5.0
Date: Tue, 24 Sep 2024 14:10:38 +0000
Message-ID: <343878.rc1773434910@nixpkgs.nixlore.dev>
In-Reply-To: <343878.rc1773290886@nixpkgs.nixlore.dev>
References: <343878@nixpkgs.nixlore.dev> <343878.rc1773290886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343878#discussion_r1773434910
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superhtml/package.nix b/pkgs/by-name/su/superhtml/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "superhtml";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kristoff-it";
> +    repo = "superhtml";
> +    rev = "v${version}";

Fixed
