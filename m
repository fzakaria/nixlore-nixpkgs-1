From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: init at v17
Date: Thu, 20 Mar 2025 20:42:30 +0000
Message-ID: <384529.rc2006426222@nixpkgs.nixlore.dev>
In-Reply-To: <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev> <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529#discussion_r2006426222
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  name = "xpra-html5";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Xpra-org";
> +    repo = "xpra-html5";
> +    rev = "v${version}";

Derivation should be `rec` to allow for this.
