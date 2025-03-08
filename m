From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.71.0 -> 1.72.0
Date: Sat, 08 Mar 2025 02:07:49 +0000
Message-ID: <388082.rc1985932371@nixpkgs.nixlore.dev>
In-Reply-To: <388082.rc1985923815@nixpkgs.nixlore.dev>
References: <388082@nixpkgs.nixlore.dev> <388082.rc1985923815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388082#discussion_r1985932371
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
> @@ -23,15 +23,15 @@
> [...]
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "valos";
>      repo = "Komikku";
>      rev = "v${version}";
> -    hash = "sha256-Y5mqSXV0a16pZVOgOjIeOrpMh8a53qLRmraLfIhKTVI=";
> +    hash = "sha256-ZYnJoTqs8xMEmsVWfLz4s0y5lCXe5kdaEko8QgrDmDg=";

Looks like it, thanks for letting me know.
