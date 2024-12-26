From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Thu, 26 Dec 2024 12:41:52 +0000
Message-ID: <367248.rc1897896807@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1897088766@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1897088766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1897896807
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "4.4-01";
> +  pname = "imager";
> +
> +  src = fetchurl {
> +    url = "https://dave.oasu.u-bordeaux.fr:5000/5964614a-44f2-47fd-ba18-5f155543044e/imager-last.tgz";

I'll contact the upstream developers to ask them if they could provide a stable link. Meanwhile, I could host  the source code at my university. Would that be OK?
