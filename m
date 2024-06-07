From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 07 Jun 2024 22:08:11 +0000
Message-ID: <315909.rc1631742907@nixpkgs.nixlore.dev>
In-Reply-To: <315909.rc1631647050@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.rc1631647050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1631742907
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -0,0 +1,280 @@
> [...]
> +
> +::: {.note}
> +Since `passthru` is meant for values that are useful outside the derivation (e.g. in other derivations), it has no strict schema.
> +:::
> +
> +
> +
> +## Common passthru-attributes {#sec-common-passthru-attributes}

This PR is roughly intended to force this sort of decision. (My primary goal here is that we find clarity on whether and to what extent the passthru should be documented in the manual and/or repo-internal docs and end up with a razor sharp enough to look at a given attr and decide whether/where to document it). 

As long as we leave with that razor in hand, I won't be put out if the result is that we close this PR and do something else. (I'm not sure if it will make sense to have a full passthru chapter if, in practice, we think no or very few attrs would be appropriately documented there instead of in-repo.)

CC: @roberth, since this PR results from discussion with him.
