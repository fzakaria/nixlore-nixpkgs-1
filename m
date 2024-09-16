From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 09:18:09 +0000
Message-ID: <342072.rc1760800587@nixpkgs.nixlore.dev>
In-Reply-To: <342072.rc1760776335@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.rc1760776335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760800587
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +14,59 @@
> [...]
> +
> +    All other attributes in the set remain as-is.
> +  */
> +  normalizeHashes = {
> +    hashTypes ? [ "sha256" ],
> +    required ? true,
> +  }: args:
> +    with builtins; with lib;

Yeah, that was part of what I had in mind  :+1:
