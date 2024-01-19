From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Fri, 19 Jan 2024 19:01:03 +0000
Message-ID: <279790.rc1459569686@nixpkgs.nixlore.dev>
In-Reply-To: <279790.rc1459569518@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.rc1459569518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1459569686
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "powersploit";
> +  version = "3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PowerShellMafia";
> +    repo = "PowerSploit";
> +    rev = "v${finalAttrs.version}";

remember to bump the hash
