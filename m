From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Thu, 15 May 2025 16:50:43 +0000
Message-ID: <400046.rc2091609063@nixpkgs.nixlore.dev>
In-Reply-To: <400046.rc2089725725@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.rc2089725725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2091609063
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qttools,
> +  zlib,
> +  gnumake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "x2gokdriveclient";
> +  version = "0.0.0.1";

having looked at the commits since 0.0.0.1 I think I should try and build the newer version. Not much has changed but some fixes with paths and initialization fixups that seem more sane suggest I should try and pull them in. Thanks :)
