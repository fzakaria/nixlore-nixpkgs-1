From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Wed, 28 May 2025 17:38:50 +0000
Message-ID: <411547.rc2112430475@nixpkgs.nixlore.dev>
In-Reply-To: <411547.rc2112255476@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev> <411547.rc2112255476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#discussion_r2112430475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -332,6 +332,41 @@ rec {
> [...]
> +    `from`
> +    : The string to be replaced
> +
> +    `to`
> +    : The string to replace with
> +
> +    `s`
> +    : The original string where replacements will be made

Eta-expanding it has a runtime cost.

IIUC @philiptaron your comment is about the implementation, not the documentation?
