From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Thu, 11 Jul 2024 06:45:50 +0000
Message-ID: <325779.rc1673492901@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1673141987@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1673141987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1673492901
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  curl,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "wcurl";
> +  version = "2024-07-07";

@lelgenio thank you. I'm glad that upstream improved their versioning. I've made the changes you suggested.
