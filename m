From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 0.29.1 -> 0.29.2
Date: Mon, 07 Jul 2025 16:36:58 +0000
Message-ID: <423155.rc2190599027@nixpkgs.nixlore.dev>
In-Reply-To: <423155.patch.6766db42847c@nixpkgs.nixlore.dev>
References: <423155@nixpkgs.nixlore.dev> <423155.patch.6766db42847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423155#discussion_r2190599027
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
> @@ -85,7 +85,7 @@ buildGoModule (finalAttrs: {
>  
>    meta = {
>      homepage = "https://apko.dev/";
> -    changelog = "https://github.com/chainguard-dev/apko/blob/main/NEWS.md";
> +    changelog = "https://github.com/chainguard-dev/apko/releases/tag/v${finalAttrs.version}";

You clearly changed this line _before_ running `nix-update`. So why didn't you commit it first?

Just like last time, our commit conventions ask for one commit for each logical unit.
The changelog URL didn't change as part of 0.29.2.
