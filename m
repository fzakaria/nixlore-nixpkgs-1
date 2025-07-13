From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldmud: 3.6.7 -> 3.6.8
Date: Sun, 13 Jul 2025 14:05:07 +0000
Message-ID: <424458.rc2203402492@nixpkgs.nixlore.dev>
In-Reply-To: <424458.patch.7ed1c991f11b@nixpkgs.nixlore.dev>
References: <424458@nixpkgs.nixlore.dev> <424458.patch.7ed1c991f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424458#discussion_r2203402492
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
> @@ -26,29 +26,29 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ldmud";
> -    repo = "ldmud";
> -    rev = version;
> -    sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-ojOLM1vkuwuF0vXx6lCH0+OlyLkkOOnTJEUiZPpUhzo=";

```suggestion
    hash = "sha256-ojOLM1vkuwuF0vXx6lCH0+OlyLkkOOnTJEUiZPpUhzo=";
```
