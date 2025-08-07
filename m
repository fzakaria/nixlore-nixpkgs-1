From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Thu, 07 Aug 2025 09:27:33 +0000
Message-ID: <294383.rc2259694669@nixpkgs.nixlore.dev>
In-Reply-To: <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev> <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#discussion_r2259694669
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -740,3 +740,23 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +
> +recommended uses:
> +- `meta.maintainers = with lib.maintainers; [ ... ]`
> +- for packages with **multiple** licenses: `meta.license = with lib.licenses; [ ... ]`
> +
> +acceptable uses:
> +- `meta = with lib; { ... }`
> +  this allows you to not have to write `lib` twice for `licenses` and `maintainers`, at the cost of nesting `with`.

With the big effort going on to move away from `meta = with lib;`, this is certainly not "acceptable" anymore, today.
