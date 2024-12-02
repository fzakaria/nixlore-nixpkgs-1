From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: 18.2.0 -> 19.0.3
Date: Mon, 02 Dec 2024 20:00:12 +0000
Message-ID: <360805.rc1866534655@nixpkgs.nixlore.dev>
In-Reply-To: <360805.patch.617c502f9804@nixpkgs.nixlore.dev>
References: <360805@nixpkgs.nixlore.dev> <360805.patch.617c502f9804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360805#discussion_r1866534655
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -55,6 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        name = "update-angular-language-server";
>        runtimeInputs = [
>          curl
> +        jq

Not needed as stated above.
