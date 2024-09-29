From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 16:58:37 +0000
Message-ID: <345325.rc1780087853@nixpkgs.nixlore.dev>
In-Reply-To: <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780087853
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "unnamed-sdvx-clone";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Drewol";
> +    repo = "unnamed-sdvx-clone";
> +    rev = "v" + finalAttrs.version;

prefer "refs/tags/v${finalAttrs.version}"
