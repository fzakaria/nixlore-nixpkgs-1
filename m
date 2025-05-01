From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastfetch: additional feature flags; fastfetchMinimal: init at 2.42.0
Date: Thu, 01 May 2025 04:02:38 +0000
Message-ID: <403209.rc2069823123@nixpkgs.nixlore.dev>
In-Reply-To: <403209.rc2069820791@nixpkgs.nixlore.dev>
References: <403209@nixpkgs.nixlore.dev> <403209.rc2069820791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403209#discussion_r2069823123
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    nativeBuildInputs = [
> +    autoPatchelfHook

Well, shit.
