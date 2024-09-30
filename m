From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: Fix deprecated attr
Date: Mon, 30 Sep 2024 15:11:21 +0000
Message-ID: <345527.rc1781323088@nixpkgs.nixlore.dev>
In-Reply-To: <345527.patch.aed1142d79b0@nixpkgs.nixlore.dev>
References: <345527@nixpkgs.nixlore.dev> <345527.patch.aed1142d79b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345527#discussion_r1781323088
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -256,7 +256,7 @@ rec {
>    iphone64 = {
>      config = "aarch64-apple-ios";
>      # config = "aarch64-apple-darwin14";
> -    sdkVer = "14.3";
> +    darwinSdkVersion = "14.3";

Hmm
`error: Unsupported sdk: 14.3`
I'll find what sdkVer this actually is
