From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 07 Jun 2024 20:47:13 +0000
Message-ID: <315909.rc1631672172@nixpkgs.nixlore.dev>
In-Reply-To: <315909.rc1631647050@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.rc1631647050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1631672172
X-GitHub-Login: fricklerhandwerk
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

Hm, I see what you mean but I'm not convinced that passthru attributes are purely contributor-facing. As you say those are part of the external interface and I definitely ran into them as a consumer. There may be something to say about how to work with them on the contributor side, but that's a different issue for another time.
