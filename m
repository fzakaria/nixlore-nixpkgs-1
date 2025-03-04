From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 02:37:26 +0000
Message-ID: <351056.rc1978513646@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.f51b4cf90871@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.f51b4cf90871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978513646
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
> @@ -1,49 +1,19 @@
> [...]
> -set -euxo pipefail
> +set -euo pipefail
>  
> -# This script piggybacks on the automatic code generation done by the nix-community emacs overlay
> -# You can use this to avoid running lengthy code generation jobs locally
> +# This script relies on the automatic code generation done by the emacs overlay
> +# kept by nix-community
> +# You can use this to avoid running time-consuming code generation jobs locally



nit: I do not think this change is necessary and am slightly for keep it unchanged.
