From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_3.3.0_=E2=86=92_4.0.0?=
Date: Mon, 13 May 2024 08:40:34 +0000
Message-ID: <310337.rc1598092113@nixpkgs.nixlore.dev>
In-Reply-To: <310337.patch.332ab850e985@nixpkgs.nixlore.dev>
References: <310337@nixpkgs.nixlore.dev> <310337.patch.332ab850e985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310337#discussion_r1598092113
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -21,17 +21,17 @@ let
> [...]
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "annaaurora";
>      repo = "kaufkauflist";
>      rev = "v${version}";
> -    hash = "sha256-kqDNA+BALVMrPZleyPxxCyls4VKBzY2MttzO51+Ixo8=";
> +    hash = "sha256-NzEiYRLHnZhQTqzpWYTHjt1XjCZpWrk0KK94NFxNRe4=";

There's a hash mismatch in the CI build:
```
error: hash mismatch in fixed-output derivation '/nix/store/a2lw114f62hm8y6h2q9hffk4lda6lgg9-source.drv':
         specified: sha256-NzEiYRLHnZhQTqzpWYTHjt1XjCZpWrk0KK94NFxNRe4=
            got:    sha256-x30K2dYxawfebdq//9OmCCG48w0V04tDTXpvRW7lfJI=
```
