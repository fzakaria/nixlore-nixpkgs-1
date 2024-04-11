From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Thu, 11 Apr 2024 17:04:11 +0000
Message-ID: <297572.rc1561341103@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1560930262@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1560930262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1561341103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "katawa-shoujo-re-engineered";
> +  version = "1.4.4";
> +
> +  src = fetchFromGitHub {
> +    /*
> +      # alternative source:

Not at the current time.

`srcs` is usually employed when the source spreads over multiple places (e.g. engine + assets), but not for specifying backup mirrors in this fashion...

P.S.: given the recent XZ Incident, use the official one.
