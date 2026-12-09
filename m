From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Wed, 09 Dec 2026 02:57:27 +0000
Message-ID: <521762.rc4850976670@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc4810499979@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc4810499979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4850976670
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209025727.aSJEGNQAZIVPRhw8ezNg2ntCTPrlWTomLzp-l-qh-_s@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,358 @@
> [...]
> +
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      src = fetchFromGitHub {
> +        owner = "Revolutionary-Games";
> +        repo = "Thrive";
> +        rev = "v${finalAttrs.version}";

done
