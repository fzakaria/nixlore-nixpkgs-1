From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 16:13:16 +0000
Message-ID: <296127.rc1528858383@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1528789177@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1528789177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528858383
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "proton-mail";
> +  versionBase = "1.0.0";
> +  versionSuffix = "beta";
> +  version = "${versionBase}-${versionSuffix}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${versionBase}/${pname}_${versionBase}_amd64.deb";

didn't use the variable in URL as proton team seems too loose on the naming convention. the .deb name uses literal proton-mail
