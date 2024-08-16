From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Fri, 16 Aug 2024 19:15:19 +0000
Message-ID: <335188.rc1720241359@nixpkgs.nixlore.dev>
In-Reply-To: <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1720241359
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  fetchurl,
> +  variants ? [
> +    "Dark"
> +    "Light"
> +    "Red"
> +  ],
> +}:
> +stdenvNoCC.mkDerivation rec {

I know this is standard practice. But personally, I'd use a let...in expression.
