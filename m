From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_juce:_7.0.11_=E2=86=92_8.0.4?=
Date: Thu, 12 Dec 2024 20:48:49 +0000
Message-ID: <356771.rc1882865850@nixpkgs.nixlore.dev>
In-Reply-To: <356771.rc1875891798@nixpkgs.nixlore.dev>
References: <356771@nixpkgs.nixlore.dev> <356771.rc1875891798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356771#discussion_r1882865850
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -43,28 +57,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.Cocoa
> +      darwin.apple_sdk.frameworks.MetalKit
> +      darwin.apple_sdk.frameworks.WebKit
> +    ];
> +
> +  propagatedBuildInputs = [ fontconfig ];

@SuperSandro2000 Are you satisfied with the explanation?
