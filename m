From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Thu, 29 May 2025 02:16:31 +0000
Message-ID: <411547.rc2113045412@nixpkgs.nixlore.dev>
In-Reply-To: <411547.rc2112255476@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev> <411547.rc2112255476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#discussion_r2113045412
X-GitHub-Login: philiptaron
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

My comment is mostly about the documentation and involving the implementation as a side effect. As of this current PR state, `s` is documented but not in evidence. How do we make that work?
