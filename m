From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Thu, 22 May 2025 04:13:05 +0000
Message-ID: <409224.rc2101585364@nixpkgs.nixlore.dev>
In-Reply-To: <409224.rc2101533967@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev> <409224.rc2101533967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#discussion_r2101585364
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "base91";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "douzebis";
> +    repo = "base91";
> +    rev = "v0.1.0";

OK
