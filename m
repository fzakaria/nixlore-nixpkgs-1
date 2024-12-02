From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: 18.2.0 -> 19.0.3
Date: Mon, 02 Dec 2024 19:59:13 +0000
Message-ID: <360805.rc1866533512@nixpkgs.nixlore.dev>
In-Reply-To: <360805.patch.617c502f9804@nixpkgs.nixlore.dev>
References: <360805@nixpkgs.nixlore.dev> <360805.patch.617c502f9804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360805#discussion_r1866533512
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -8,17 +8,19 @@
>    angular-language-server,
>    writeShellApplication,
>    curl,
> +  jq,

`jq` is already provided by the `common-updater-scripts`: https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/common-updater/scripts.nix#L15
