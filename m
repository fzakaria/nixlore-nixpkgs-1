From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgrest: fix build on darwin
Date: Sun, 03 Nov 2024 14:30:51 +0000
Message-ID: <353375.rc1826995115@nixpkgs.nixlore.dev>
In-Reply-To: <353375.rc1826981976@nixpkgs.nixlore.dev>
References: <353375@nixpkgs.nixlore.dev> <353375.rc1826981976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353375#discussion_r1826995115
X-GitHub-Login: maralorn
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

That's correct.
