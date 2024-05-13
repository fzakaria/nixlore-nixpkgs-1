From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Mon, 13 May 2024 09:34:12 +0000
Message-ID: <310655.rc1598168069@nixpkgs.nixlore.dev>
In-Reply-To: <310655.rc1598091747@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.rc1598091747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1598168069
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-extract/default.nix b/pkgs/development/python-modules/beanhub-extract/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "beanhub_extract"
> +  ];
> +
> +  meta = with lib; {

I agree with Sandro here, it's fine if it's limited to a small scope (here `meta`, but I also find it okay for `options`). 👎 on changing it IMO.
