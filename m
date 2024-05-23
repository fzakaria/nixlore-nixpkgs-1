From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Thu, 23 May 2024 08:19:49 +0000
Message-ID: <310914.rc1611230088@nixpkgs.nixlore.dev>
In-Reply-To: <310914.patch.1b09439e9813@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev> <310914.patch.1b09439e9813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#discussion_r1611230088
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -10,8 +10,8 @@ stdenv.mkDerivation {
>    inherit meta pname version;
>  
>    src = fetchurl {
> -    url = "https://releases.lmstudio.ai/mac/arm64/${version}/b/latest/LM-Studio-${version}-arm64.dmg";
> -    hash = "sha256-kb1XoTZjhCL1+CsV+r3/EN0srzIJ43H2VMZ779dVq1k=";
> +    url = "https://releases.lmstudio.ai/mac/arm64/${version}/e/latest/LM-Studio-${version}-arm64.dmg";

Would you mind, putting the letter into a variable "revision"? As [pointed out at lmstudio](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/25), that scheme seems to be meant to last.
