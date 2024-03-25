From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add build rust package with meson example
Date: Mon, 25 Mar 2024 09:54:01 +0000
Message-ID: <298881.rc1537325495@nixpkgs.nixlore.dev>
In-Reply-To: <298881.rc1537314723@nixpkgs.nixlore.dev>
References: <298881@nixpkgs.nixlore.dev> <298881.rc1537314723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298881#discussion_r1537325495
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -651,6 +651,66 @@ buildPythonPackage rec {
> [...]
> +, wrapGAppsHook4
> +, blueprint-compiler
> +, libadwaita
> +, libsecret
> +, tracker
> +}:
> +
> +stdenv.mkDerivation rec {

I think the modification of `rec` to `finalAttrs` in the documentation should be done in another PR, after somehow `finalAttrs` is standarized. Until then, I will still write `rec` to avoid confusion caused by the difference with other examples.
