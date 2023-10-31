From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `replicate`
Date: Tue, 31 Oct 2023 19:18:29 +0000
Message-ID: <261676.rc1378066035@nixpkgs.nixlore.dev>
In-Reply-To: <261676.rc1378009124@nixpkgs.nixlore.dev>
References: <261676@nixpkgs.nixlore.dev> <261676.rc1378009124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261676#discussion_r1378066035
X-GitHub-Login: h7x4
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

I'd be okay with that. I see you commented on this in #263969 as well. Do you by any chance have an issue or discourse post, so I could keep track on this?
