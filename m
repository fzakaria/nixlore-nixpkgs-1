From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Thu, 15 Feb 2024 17:49:53 +0000
Message-ID: <287565.rc1491399428@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1485191492@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1485191492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1491399428
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  version = "0.22.0";
> +  src = fetchFromGitHub {
> +    owner = "stonith404";
> +    repo = "pingvin-share";
> +    rev = "v${version}";
> +    hash = "sha256-vQUn2yRelj4j9q5Rkqz305b7Vedv3CSpOh5HMwhWJxs=";

I didn't understand this comment, do you have an example ?
