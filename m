From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 15:00:46 +0000
Message-ID: <371943.rc1907320856@nixpkgs.nixlore.dev>
In-Reply-To: <371943.rc1907221330@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev> <371943.rc1907221330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#discussion_r1907320856
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "freerouting";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "freerouting";
> +    repo = "freerouting";
> +    tag = "v${version}";

I changed it to use `finalAttrs` after I'd put in the version declaration and forgot to change it. Good catch, thanks.
