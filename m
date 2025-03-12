From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Wed, 12 Mar 2025 22:33:28 +0000
Message-ID: <303690.rc1992385573@nixpkgs.nixlore.dev>
In-Reply-To: <303690@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1992385573
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "doom64ex-plus";
> +  version = "0-unstable-2025-01-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "atsb";
> +    repo = "Doom64EX-Plus";
> +    tag = "3fb15c40147f39573c676df35b6c92e6a0b82d77";

```suggestion
    rev = "3fb15c40147f39573c676df35b6c92e6a0b82d77";
```
