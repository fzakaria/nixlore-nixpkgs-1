From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Wed, 08 Oct 2025 12:19:35 +0000
Message-ID: <416436.rc2413670695@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408414021@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408414021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2413670695
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "plasticscm-client-core-unwrapped";
> +  version = "11.0.16.9656";
> +
> +  src = fetchurl {
> +    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_${finalAttrs.version}_amd64.deb";

You are probably right. Especially since you have the vision of cleanly representing the debian packages in the unwrapped variants.
