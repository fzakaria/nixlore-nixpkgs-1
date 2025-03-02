From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.13.2 -> 0.13.4
Date: Sun, 02 Mar 2025 21:02:16 +0000
Message-ID: <386411.rc1976717376@nixpkgs.nixlore.dev>
In-Reply-To: <386411.patch.6b6e72c3c991@nixpkgs.nixlore.dev>
References: <386411@nixpkgs.nixlore.dev> <386411.patch.6b6e72c3c991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386411#discussion_r1976717376
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
> @@ -11,7 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      name = "tinymist";
>      publisher = "myriad-dreamin";
>      inherit (tinymist) version;
> -    hash = "sha256-xdpu2dL6DQy1B6NqinTrW0DccEhsacAfYlu17rTexk0=";
> +    hash = "";

oops
