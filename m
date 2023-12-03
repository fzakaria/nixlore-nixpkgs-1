From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 08:35:36 +0000
Message-ID: <271772.rc1413026551@nixpkgs.nixlore.dev>
In-Reply-To: <271772.rc1412978809@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.rc1412978809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1413026551
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -12,21 +12,31 @@ in
> [...]
> +          "https://files.renoise.com/demo/Renoise_"
> +          (urlVersion version)
> +          "_Demo_Linux"
> +          archSuffix
> +          ".tar.gz"
> +        ];
> +    in fetchurl {
> +      urls = map mkUrl (lib.attrsets.cartesianProductOfSets {

All right, that’s all done now. Please review the current changeset ([link to updated commit hash](https://github.com/NixOS/nixpkgs/pull/271772/commits/6c8d4fe70824b210e68e15352f6c668a1ce232ed) for posterity).
