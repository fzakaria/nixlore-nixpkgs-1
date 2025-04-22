From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .
Date: Tue, 22 Apr 2025 17:36:35 +0000
Message-ID: <400766.rc2054557571@nixpkgs.nixlore.dev>
In-Reply-To: <400766.patch.e38c29f06c2d@nixpkgs.nixlore.dev>
References: <400766@nixpkgs.nixlore.dev> <400766.patch.e38c29f06c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400766#discussion_r2054557571
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
> @@ -20,12 +20,9 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "The MOE Standard Kai Font, a Chinese font by the Ministry of Education, ROC (Taiwan)";
> +    description = "The MOE Kai font, a regular-script-style Chinese character typeface";

Current version of [`pkg/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes) forbids `meta.description` starting with an article.

```suggestion
    description = "MOE Kai font, a regular-script-style Chinese character typeface";
```
