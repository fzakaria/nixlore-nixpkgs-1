From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Sun, 18 May 2025 15:57:02 +0000
Message-ID: <408290.rc2094564552@nixpkgs.nixlore.dev>
In-Reply-To: <408290.patch.3c29d959b3e9@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev> <408290.patch.3c29d959b3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#discussion_r2094564552
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "nerdlog";
> +  version = "1.7.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "dimonomid";
> +    repo = "${finalAttrs.pname}";

use of pname like this is discouraged
