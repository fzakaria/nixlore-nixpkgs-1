From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legal-reference-extraction: init at 0-unstable-2021-01-19
Date: Sat, 13 Sep 2025 12:07:06 +0000
Message-ID: <377634.rc2346499620@nixpkgs.nixlore.dev>
In-Reply-To: <377634.patch.2533e2cf15ab@nixpkgs.nixlore.dev>
References: <377634@nixpkgs.nixlore.dev> <377634.patch.2533e2cf15ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377634#discussion_r2346499620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/legal-reference-extraction/default.nix b/pkgs/development/python-modules/legal-reference-extraction/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [ "refex.extractor" ];
> +
> +  meta = {
> +    description = "legal reference extraction";
> +    homepage = "https://github.com/openlegaldata/legal-reference-extraction";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gm6k ];

This maintainer entry doesn't exist anymore, but the new package needs a maintainer to be added.
