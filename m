From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Take advantage of section descriptions
Date: Mon, 20 Nov 2023 17:06:10 +0000
Message-ID: <268619.rc1399504527@nixpkgs.nixlore.dev>
In-Reply-To: <268619.rc1399468145@nixpkgs.nixlore.dev>
References: <268619@nixpkgs.nixlore.dev> <268619.rc1399468145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268619#discussion_r1399504527
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1,5 +1,5 @@
> +/* Operations on attribute sets. */
>  { lib }:
> -# Operations on attribute sets.

Yeah, I think this was used to be able to distinguish between doc comments and other comments. By using `/*` for all doc comments it's clear what's gonna get rendered.

I guess this won't be a concern anymore once [RFC 145](https://github.com/NixOS/rfcs/pull/145) is implemented in nixdoc though :)
