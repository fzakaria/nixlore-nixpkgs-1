From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix docs: remove `with lib;` from example code
Date: Wed, 06 Mar 2024 17:29:44 +0000
Message-ID: <293767.rc1514896551@nixpkgs.nixlore.dev>
In-Reply-To: <293767.rc1514661595@nixpkgs.nixlore.dev>
References: <293767@nixpkgs.nixlore.dev> <293767.rc1514661595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293767#discussion_r1514896551
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -130,12 +130,12 @@ buildPythonPackage rec {
> [...]
>      description = "Framework for writing tests";
>      homepage = "https://github.com/pytest-dev/pytest";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ domenkozar lovek323 madjar lsix ];
>    };
>  }

> Likely because they were added for all descriptions during the docs migration.

And they continue to be added by novices and veterans alike - I bet a chocolate bar they don't know why `lib.mdDoc` is there since `with lib;` is already there.
