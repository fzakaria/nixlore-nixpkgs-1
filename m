From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite-xl: 2.1.1 -> 2.1.3
Date: Thu, 08 Feb 2024 10:55:55 +0000
Message-ID: <277493.rc1482779175@nixpkgs.nixlore.dev>
In-Reply-To: <277493.rc1482716968@nixpkgs.nixlore.dev>
References: <277493@nixpkgs.nixlore.dev> <277493.rc1482716968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277493#discussion_r1482779175
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "2.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "lite-xl";
>      repo = "lite-xl";
>      rev = "v${version}";
> -    sha256 = "sha256-tZ9bCazs4ygNl5RKFNUtxboaMcG8a7mIz2FuiExX1d4=";
> +    sha256 = "sha256-kl3vgBP+ExgZfdyOlqAEhUdR+kG8dAjyvVSm2I4e9yg=";

Thanks, resolved in e17bbcca2e1bf27083433f01911a8d304dcd724e!
