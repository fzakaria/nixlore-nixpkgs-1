From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: init at 7.2.5
Date: Tue, 16 Apr 2024 16:57:39 +0000
Message-ID: <302935.rc1567687704@nixpkgs.nixlore.dev>
In-Reply-To: <302935.rc1560175035@nixpkgs.nixlore.dev>
References: <302935@nixpkgs.nixlore.dev> <302935.rc1560175035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302935#discussion_r1567687704
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "valkey";
> +  version = "7.2.4-rc1";
> +
> +  src = fetchFromGitHub {
> +    owner = "valkey-io";
> +    repo = "valkey";
> +    rev = finalAttrs.version;

yea it was mostly a nitpick as an override will simply change `src` anyways
