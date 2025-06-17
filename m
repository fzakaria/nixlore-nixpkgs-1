From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: 4.4.0 -> 5.1.0
Date: Tue, 17 Jun 2025 15:07:03 +0000
Message-ID: <417561.rc2152521300@nixpkgs.nixlore.dev>
In-Reply-To: <417561.rc2152466245@nixpkgs.nixlore.dev>
References: <417561@nixpkgs.nixlore.dev> <417561.rc2152466245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417561#discussion_r2152521300
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim/nominatim-api.nix b/pkgs/by-name/no/nominatim/nominatim-api.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "nominatim";
> +  version = "5.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "osm-search";
> +    repo = "Nominatim";
> +    rev = "v${version}";

Fixed. Thanks.
