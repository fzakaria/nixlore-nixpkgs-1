From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:59:52 +0000
Message-ID: <385145.rc1986344537@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.14bb4cc5a860@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.14bb4cc5a860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986344537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/web.nix b/pkgs/by-name/op/opencloud/web.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "opencloud-web";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "web";
> +    rev = "v${finalAttrs.version}";

Should be tag
