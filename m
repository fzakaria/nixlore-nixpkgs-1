From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:58:31 +0000
Message-ID: <385145.rc1986344306@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.859d7ce878e6@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.859d7ce878e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986344306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "opencloud-idp-web";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "opencloud";
> +    rev = "v${finalAttrs.version}";

This could be tag =
