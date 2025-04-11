From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .
Date: Fri, 11 Apr 2025 13:32:20 +0000
Message-ID: <397573.rc2039574204@nixpkgs.nixlore.dev>
In-Reply-To: <397573.patch.0ba32d516ff1@nixpkgs.nixlore.dev>
References: <397573@nixpkgs.nixlore.dev> <397573.patch.0ba32d516ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397573#discussion_r2039574204
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
> @@ -10,8 +10,8 @@ stdenvNoCC.mkDerivation rec {
>  
>    src = fetchzip {
>      name = "${pname}-${version}";
> -    url = "http://language.moe.gov.tw/001/Upload/Files/site_content/M0001/MoeLI-3.0.zip";
> -    sha256 = "0b4kjdk0h0hx446swi0wzawia0mf16qh9b6v4h4nqg8qx0p2sd3c";
> +    url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/MoeLI-3.0.zip";
> +    hash = "sha256-/X5jPtjOvJTUbiKV5r2dWIFL5ft0iemdwj+Zt+Q13OA=";

(Note: the hash is changed, not just converted to sri)
