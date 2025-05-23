From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cairosvg: 2.7.1 -> 2.8.2
Date: Fri, 23 May 2025 20:58:50 +0000
Message-ID: <410268.rc2105413246@nixpkgs.nixlore.dev>
In-Reply-To: <410268.patch.8493b639e188@nixpkgs.nixlore.dev>
References: <410268@nixpkgs.nixlore.dev> <410268.patch.8493b639e188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410268#discussion_r2105413246
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
> @@ -1,47 +1,52 @@
> [...]
>  
> -  propagatedNativeBuildInputs = [ cairocffi ];
> +  nativeBuildInputs = [ cairocffi ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

Spurious format change in the update commit, I'd at least move it back to the previous commit.
