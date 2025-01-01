From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 0.176.0 -> 1.1.0
Date: Wed, 01 Jan 2025 17:25:28 +0000
Message-ID: <335293.rc1900435242@nixpkgs.nixlore.dev>
In-Reply-To: <335293.patch.94f9d8b7c22a@nixpkgs.nixlore.dev>
References: <335293@nixpkgs.nixlore.dev> <335293.patch.94f9d8b7c22a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335293#discussion_r1900435242
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix
> @@ -2,23 +2,25 @@
> [...]
> +  meta = {
>      description = "C++, header-only library for constructing JSON and JSON-like data formats";
>      homepage = "https://danielaparker.github.io/jsoncons/";
> -    changelog = "https://github.com/danielaparker/jsoncons/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> -    license = licenses.boost;
> -    maintainers = with maintainers; [ sikmir ];
> -    platforms = platforms.all;
> +    changelog = "https://github.com/danielaparker/jsoncons/blob/${finalAttrs.src.tag}/CHANGELOG.md";

You shouldn't depend on `src.tag` in `meta` (can't find the relevant umbrella issue for this).
