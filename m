From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space2meta: init at 0.2.0
Date: Wed, 07 May 2025 00:18:06 +0000
Message-ID: <404752.rc2076571955@nixpkgs.nixlore.dev>
In-Reply-To: <404752.patch.684380187e30@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev> <404752.patch.684380187e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752#discussion_r2076571955
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/space2meta.nix b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-MvpIe230I0TNzTO6ol1+DrpcFgqw0gF9Z22WMQLujb4=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/interception/linux/plugins/space2meta";
> +    description = "Turn your space key into the meta key (a.k.a. win key, OS key, super key) when chorded to another key (on key release only).";

The description should be one short factual sentence, see: 
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes for more details
