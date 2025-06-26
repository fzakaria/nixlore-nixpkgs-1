From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] correct the link to workflow file in pkgs/by-name/README.md
Date: Thu, 26 Jun 2025 06:38:32 +0000
Message-ID: <420031.rc2168275000@nixpkgs.nixlore.dev>
In-Reply-To: <420031.patch.e6b23a481802@nixpkgs.nixlore.dev>
References: <420031@nixpkgs.nixlore.dev> <420031.patch.e6b23a481802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420031#discussion_r2168275000
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -140,7 +140,7 @@ You can locally emulate the CI check using
>  $ ./ci/nixpkgs-vet.sh master
>  ```
>  
> -See [here](../../.github/workflows/nixpkgs-vet.yml) for more info.
> +See [here](../../.github/workflows/lint.yml) for more info.

tbh, I don't see much additional information in there (anymore). I'd just remove the whole sentence.
