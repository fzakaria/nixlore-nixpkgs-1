From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: migrate to by-name, modernize, adopt
Date: Tue, 18 Feb 2025 21:43:32 +0000
Message-ID: <382117.rc1960634329@nixpkgs.nixlore.dev>
In-Reply-To: <382117.rc1956958748@nixpkgs.nixlore.dev>
References: <382117@nixpkgs.nixlore.dev> <382117.rc1956958748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382117#discussion_r1960634329
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Linter for prose";
> +    mainProgram = "proselint";
> +    homepage = "https://github.com/amperser/proselint";
> +    changelog = "https://github.com/amperser/proselint/blob/main/CHANGELOG.md#proselint${
> +      lib.replaceStrings [ "." ] [ "" ] version
> +    }";
> +    downloadPage = "https://pypi.org/project/proselint/${version}/#files";

opted to drop it
