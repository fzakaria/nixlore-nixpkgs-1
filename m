From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `replicate`
Date: Tue, 07 Nov 2023 17:28:05 +0000
Message-ID: <261676.rc1385292450@nixpkgs.nixlore.dev>
In-Reply-To: <261676.rc1378009124@nixpkgs.nixlore.dev>
References: <261676@nixpkgs.nixlore.dev> <261676.rc1378009124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261676#discussion_r1385292450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -144,6 +144,19 @@ rec {
> [...]
> +
> +    Example:
> +      replicateString 3 "v"
> +      => "vvv"
> +      replicateString 5 "hello"
> +      => "hellohellohellohellohello"
> +  */
> +  replicateString = n: s: concatStrings (lib.replicate n s);

Opened https://github.com/NixOS/nixpkgs/issues/266103 :)
