From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve documentation for writeText* functions
Date: Sat, 30 Dec 2023 10:34:21 +0000
Message-ID: <277171.rc1438550158@nixpkgs.nixlore.dev>
In-Reply-To: <277171.rc1438292490@nixpkgs.nixlore.dev>
References: <277171@nixpkgs.nixlore.dev> <277171.rc1438292490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277171#discussion_r1438550158
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -60,9 +60,57 @@ This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr
> [...]
> +  preferLocalBuild = false;
> +}
> +```
> +
> +Note that the output of `writeText` is a derivation, which will coerce to the store path of its output,
> +which will not match the path of the actual file if `destination` is set.
> +
> +Many more functions wrap `writeTextFile`, including `writeText`, `writeTextDir`, `writeScript`, and `writeScriptBin`.

As much as I don't want to throw this over the fence, I'm not sure I have it in me right now to handle a large scale cleanup like this. If anyone's interested, feel free to take over.
