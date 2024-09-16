From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Mon, 16 Sep 2024 20:52:03 +0000
Message-ID: <337451.rc1761949891@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1757688485@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1757688485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1761949891
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "instant-scala";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jatcwang";
> +    repo = "instant-scala";
> +    rev = "/refs/tags/v${finalAttrs.version}";

Fixed
