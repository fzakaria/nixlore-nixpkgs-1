From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation conventions to keep a consistent style
Date: Thu, 04 Jan 2024 23:46:24 +0000
Message-ID: <278762.rc1442372496@nixpkgs.nixlore.dev>
In-Reply-To: <278762.rc1442269048@nixpkgs.nixlore.dev>
References: <278762@nixpkgs.nixlore.dev> <278762.rc1442269048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278762#discussion_r1442372496
X-GitHub-Login: DanielSidhion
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

Although it looks generic, this is a [real life example from Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/images/dockertools.section.md?plain=1#L122-L130). I picked this part because it shows essentially all patterns used (marking as optional and showing default value).
