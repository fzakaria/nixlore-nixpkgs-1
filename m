From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Thu, 30 May 2024 14:35:17 +0000
Message-ID: <315909.rc1620846210@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1620846210
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -0,0 +1,253 @@
> [...]
> +Many `passthru` attributes are situational, so this section only attempts to list recurring attributes and patterns.
> +Very broadly, passthru attributes listed here fall in one of these categories:
> +
> +
> +- Attributes that are (at least in theory) globally relevant--you could find them on any derivation in nixpkgs (generally because they don't entail any special support be built into the derivation they're added to).
> +  Common examples of this type are `passthru.tests` and `passthru.updateScript`.
> +- Common patterns for adding extra functionality to a derivation (which do tend to entail building support into the derivation or its passthru).
> +  Common examples of this type are `passthru.optional-dependencies`, `passthru.withPlugins`, and `passthru.withPackages`.

I've waffled a little about whether the razor is something the _text_ should try to qualify, or just something we can leave in a comment.

I did a bit of both to force that discussion :)
