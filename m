From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: init at 4.38.2
Date: Sun, 29 Dec 2024 23:04:11 +0000
Message-ID: <369050.rc1899205927@nixpkgs.nixlore.dev>
In-Reply-To: <369050.patch.1f5284873306@nixpkgs.nixlore.dev>
References: <369050@nixpkgs.nixlore.dev> <369050.patch.1f5284873306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369050#discussion_r1899205927
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "tuist";
> +  version = "4.38.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tuist/tuist/releases/download/${finalAttrs.version}/tuist.zip";

As the source is available, please download that and compile from source instead
