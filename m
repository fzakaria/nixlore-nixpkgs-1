From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Tue, 01 Apr 2025 14:59:14 +0000
Message-ID: <394871.rc2023039826@nixpkgs.nixlore.dev>
In-Reply-To: <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2023039826
X-GitHub-Login: dsalwasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kaminpar";
> +  version = "3.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "KaHIP";
> +    repo = "KaMinPar";
> +    rev = "v${finalAttrs.version}";

Fixed, thanks!
