From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Wed, 26 Jun 2024 20:45:45 +0000
Message-ID: <322733.rc1655505517@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1655495890@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1655495890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1655505517
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -57,6 +57,11 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
>  
>  This keeps the conversation focused and has a higher chance of getting merged.
>  
> +### Ensure backwards compatibility
> +
> +`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
> +Because of that it's important to make sure that the interface isn't changed in a breaking way.

for example: @infinisil you do realize that this would have made the markdown transition *completely impossible*, right? "no breaking changes" is a nonsensical policy for anything that isn't capital d Done (and for those things it's not necessary, because they're *done*.)

(this includes your revised position of "if not released yet".)
