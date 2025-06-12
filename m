From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacebar: refactor package definitions
Date: Thu, 12 Jun 2025 14:41:47 +0000
Message-ID: <415363.rc2142959278@nixpkgs.nixlore.dev>
In-Reply-To: <415363.patch.f9367aa88d89@nixpkgs.nixlore.dev>
References: <415363@nixpkgs.nixlore.dev> <415363.patch.f9367aa88d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415363#discussion_r2142959278
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
> @@ -3,16 +3,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "cmacrae";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "spacebar";
> +    tag = "v${finalAttrs.version}";
>      sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";

```suggestion
    hash = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
```

While you are at it
