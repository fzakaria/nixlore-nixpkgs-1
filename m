From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgrest: fix build on darwin
Date: Sun, 03 Nov 2024 14:47:08 +0000
Message-ID: <353375.rc1826998327@nixpkgs.nixlore.dev>
In-Reply-To: <353375.rc1826981976@nixpkgs.nixlore.dev>
References: <353375@nixpkgs.nixlore.dev> <353375.rc1826981976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353375#discussion_r1826998327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -652,6 +652,8 @@ package-maintainers:
>      - minio-hs
>      - smtp-mail
>      - pdftotext
> +  wolfgangwalther:
> +    - postgrest

Did that. There is an unrelated change for a different package coming up after running that script, so I wasn't sure whether that was intended. I didn't commit that part.
