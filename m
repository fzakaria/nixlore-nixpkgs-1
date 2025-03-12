From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.176.3 -> 1.177.7
Date: Wed, 12 Mar 2025 20:34:40 +0000
Message-ID: <389344.rc1992251737@nixpkgs.nixlore.dev>
In-Reply-To: <389344.patch.93c8fa157539@nixpkgs.nixlore.dev>
References: <389344@nixpkgs.nixlore.dev> <389344.patch.93c8fa157539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389344#discussion_r1992251737
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -110,7 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      owner = "zed-industries";
>      repo = "zed";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-5bn70R5phHZmAf/71IK8o2laHcCo92cCiaKQ7xo0Uag=";
> +    hash = "sha256-STMDbUMsQAPJCDJMFFpb18fBtzOjxvhvsqx94MpCTac=";

you should also update `cargoHash = "sha256-NbjoaHZpqjWz6AnuE9EXAMuyeXldlm4QB765fp6QVlI=";` :see_no_evil:
