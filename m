From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: don't print full binary path in help message
Date: Mon, 12 Feb 2024 21:59:05 +0000
Message-ID: <288256.rc1486829006@nixpkgs.nixlore.dev>
In-Reply-To: <288256.patch.ced003cbf219@nixpkgs.nixlore.dev>
References: <288256@nixpkgs.nixlore.dev> <288256.patch.ced003cbf219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288256#discussion_r1486829006
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -14,6 +14,10 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-10c2zddALy7+CGxhjUC6tMLQcZ3WmLeRY1bNKWunAys=";
>    };
>  
> +  patches = [
> +    ./help.patch

It would be nice to link to the upstream PR. Or even using `fetchPatch` with the upstream commit as a source. But I'm not too concerned with carrying this tiny patch.
