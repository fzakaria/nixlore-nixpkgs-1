From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kopf: init at 1.37.5
Date: Sun, 30 Mar 2025 10:46:02 +0000
Message-ID: <393742.rc2020122428@nixpkgs.nixlore.dev>
In-Reply-To: <393742.patch.eaff6236cc4c@nixpkgs.nixlore.dev>
References: <393742@nixpkgs.nixlore.dev> <393742.patch.eaff6236cc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393742#discussion_r2020122428
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytestCheckHook
> +    pyngrok
> +    pytest-timeout
> +    pytest-asyncio
> +    pytest-mock
> +    freezegun
> +    certvalidator
> +    aresponses

Here too.
