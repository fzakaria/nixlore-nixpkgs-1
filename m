From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] .
Date: Tue, 22 Apr 2025 17:34:15 +0000
Message-ID: <400765.rc2054554321@nixpkgs.nixlore.dev>
In-Reply-To: <400765.patch.86c7ce749bd0@nixpkgs.nixlore.dev>
References: <400765@nixpkgs.nixlore.dev> <400765.patch.86c7ce749bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400765#discussion_r2054554321
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
> @@ -22,13 +22,9 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "The MOE Li Font, a clerical Chinese font by the Ministry of Education, ROC (Taiwan)";
> +    description = "The MOE Li font, a clerical-script-style Chinese character typeface";

Current version of [`pkg/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes) forbids `meta.description` starting with an article.

```suggestion
    description = "MOE Li font, a clerical-script-style Chinese character typeface";
```
