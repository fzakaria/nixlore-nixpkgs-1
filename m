From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.05] Development shell with a pinned nixfmt
Date: Fri, 12 Jul 2024 20:16:58 +0000
Message-ID: <326630.rc1676420404@nixpkgs.nixlore.dev>
In-Reply-To: <326630.patch.ebfc5f8b60c1@nixpkgs.nixlore.dev>
References: <326630@nixpkgs.nixlore.dev> <326630.patch.ebfc5f8b60c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326630#discussion_r1676420404
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -11,11 +11,14 @@
> [...]
> -# GitHub actions
> +# CI
>  /.github/workflows @NixOS/Security @Mic92 @zowoq
> +/.github/workflows/check-nix-format.yml @infinisil
> +/ci @infinisil
>  
> -# EditorConfig
> +# Develompent support

```suggestion
# Development support
```
(I get this is a backport PR and this may not be relevant then. Then, just ignore it.)
