From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:45:51 +0000
Message-ID: <316427.rc1623641610@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641610
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -368,143 +368,155 @@ let
> [...]
> +              sha256 = "sha256-g/FwWE+Rzmzm5Y+irvd1AJodbp6kPHJIFOFDPhaRlXc=";
> +            };}))
> +          (cl-webkit2.overrideAttrs (final: prev: {
> +            src = pkgs.fetchFromGitHub {
> +              owner = "joachifm";
> +              repo = "cl-webkit";
> +              rev = "66fd0700111586425c9942da1694b856fb15cf41";
> +              sha256 = "sha256-t/B9CvQTekEEsM/ZEp47Mn6NeZaTYFsTdRqclfX9BNg=";

```suggestion
              hash = "sha256-t/B9CvQTekEEsM/ZEp47Mn6NeZaTYFsTdRqclfX9BNg=";
```
