From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Fri, 11 Jul 2025 15:44:05 +0000
Message-ID: <414612.rc2201075767@nixpkgs.nixlore.dev>
In-Reply-To: <414612.patch.91e91bc5963b@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev> <414612.patch.91e91bc5963b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#discussion_r2201075767
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -256,3 +165,138 @@ services:
> [...]
> +Derivations are nested under the `cuda` attribute due to an OfBorg quirk where evaluation failures (in this case, due to the presence of unfree licenses) cause the enclosing attribute set to be discarded, preventing discovery, evaluation, and building of the other attributes in the set.
> +:::
> +
> +#### `passthru.testers` {#cuda-passthru-testers}
> +
> +Attributes added to `passthru.testers` are derivations which produce an executable which runs a test. The produced executable should:
> +
> +- Take care to set up the environment, make temporary directories, and so on.

Any more details for "and so on" or is it common enough knowledge amonst CUDA contributors?
