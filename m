From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-cursors: init at 2021-08-01
Date: Thu, 20 Feb 2025 06:24:57 +0000
Message-ID: <383559.rc1962926950@nixpkgs.nixlore.dev>
In-Reply-To: <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev> <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559#discussion_r1962926950
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "layan-cursors";
> +  version = "2021-08-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "Layan-cursors";
> +    rev = "${finalAttrs.version}";

tag =
