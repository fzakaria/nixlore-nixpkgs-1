From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: 7.2.2 -> 7.2.2-unstable-2024-01-20
Date: Sat, 20 Jan 2024 18:08:55 +0000
Message-ID: <282384.rc1460585912@nixpkgs.nixlore.dev>
In-Reply-To: <282384.patch.7ae86ead3755@nixpkgs.nixlore.dev>
References: <282384@nixpkgs.nixlore.dev> <282384.patch.7ae86ead3755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282384#discussion_r1460585912
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lazpaint/default.nix b/pkgs/applications/graphics/lazpaint/default.nix
> @@ -1,30 +1,30 @@
> [...]
> -    sha256 = "sha256-btg9DMdYg+C8h0H7MU+uoo2Kb4OeLHoxFYHAv7LbLBA=";
> +    rev = "v8.0";
> +    hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
>    };
>  in stdenv.mkDerivation rec {
>    pname = "lazpaint";
> -  version = "7.2.2";
> +  version = "unstable-2024-01-20";

This should be `7.2.2-unstable-2024-01-20` - https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
