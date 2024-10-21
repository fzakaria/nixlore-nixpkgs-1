From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Mon, 21 Oct 2024 05:12:02 +0000
Message-ID: <342933.rc1808111767@nixpkgs.nixlore.dev>
In-Reply-To: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1808111767
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "rime-ice";
> +  version = "0-unstable-2024-09-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "iDvel";
> +    repo = "rime-ice";
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

Could you check the hash again?
```
error: hash mismatch in fixed-output derivation '/nix/store/y283j2aa086rkyj0jf177nnhvsfl6pdn-source.drv':
         specified: sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=
            got:    sha256-6leug6CxZjg855fjW2mKPLcmMTO/KE9xjLm9hbZH2Fo=
```
