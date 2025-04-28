From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipsak: 4.1.2.1 -> 4.5.12.1
Date: Mon, 28 Apr 2025 08:21:15 +0000
Message-ID: <400772.rc2063155097@nixpkgs.nixlore.dev>
In-Reply-To: <400772.patch.ec038e960e0d@nixpkgs.nixlore.dev>
References: <400772@nixpkgs.nixlore.dev> <400772.patch.ec038e960e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400772#discussion_r2063155097
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sipsak/package.nix b/pkgs/by-name/si/sipsak/package.nix
> @@ -26,17 +27,21 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "sipwise";
>      repo = "sipsak";
> -    rev = "mr${version}";
> -    hash = "sha256-y9P6t3xjazRNT6lDZAx+CttdyXruC6Q14b8XF9loeU4=";
> +    rev = "mr${finalAttrs.version}";

```suggestion
    tag = "mr${finalAttrs.version}";
```
