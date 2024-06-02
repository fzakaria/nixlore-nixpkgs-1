From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:44:42 +0000
Message-ID: <316427.rc1623641448@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641448
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -368,143 +368,155 @@ let
> [...]
> +          sqlite
> +          # TODO: Remove these overrides after quicklisp updates past the June 2023 release
> +          (trivial-clipboard.overrideAttrs (final: prev: {
> +            src = pkgs.fetchFromGitHub {
> +              owner = "snmsts";
> +              repo = "trivial-clipboard";
> +              rev = "50b3d3a25717ac78fb1f0517635c3cb1c31c7667";
> +              sha256 = "sha256-QVLSkgVZ4r+XYIhor9UX4hVY8CvBE3M3mQdjwrcl8qk=";

```suggestion
              hash = "sha256-QVLSkgVZ4r+XYIhor9UX4hVY8CvBE3M3mQdjwrcl8qk=";
```
