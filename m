From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Thu, 30 May 2024 14:32:54 +0000
Message-ID: <315909.rc1620841959@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1620841959
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -0,0 +1,253 @@
> [...]
> +One example of the passthru's power is how it enables us to associate the package for an interpreter Python or Ruby with a set of modules built for that specific interpreter (e.g., `python.pkgs` and `ruby.gems`) and to build runtime environments with a collection of those modules (e.g., (`python.withPackages`)[#python.withpackages-function] and `ruby.withPackages`).
> +
> +
> +::: {.note}
> +Since `passthru` is meant for values that are useful outside the derivation (e.g. in other derivations), it has no strict schema.
> +:::
> +
> +

Still undecided on this. Roughly a TODO, but I didn't want to go off searching for a real example of this and writing it up if all of this is off-base in the first place.
