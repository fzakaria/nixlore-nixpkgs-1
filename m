From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation conventions to keep a consistent style
Date: Thu, 04 Jan 2024 21:29:07 +0000
Message-ID: <278762.rc1442269048@nixpkgs.nixlore.dev>
In-Reply-To: <278762.patch.016680fcf62c@nixpkgs.nixlore.dev>
References: <278762@nixpkgs.nixlore.dev> <278762.patch.016680fcf62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278762#discussion_r1442269048
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -139,3 +152,54 @@ watermelon
> [...]
> +
> +  `tag` _optional_
> +
> +  : Tag of the generated image.
> +
> +      _Default value:_ the output path's hash.
> +
> +  ```

I would add a real life example here directly from the Nixpkgs code, just in case.
