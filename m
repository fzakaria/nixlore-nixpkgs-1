From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add build rust package with meson example
Date: Mon, 25 Mar 2024 15:34:13 +0000
Message-ID: <298881.rc1537798546@nixpkgs.nixlore.dev>
In-Reply-To: <298881.rc1537314723@nixpkgs.nixlore.dev>
References: <298881@nixpkgs.nixlore.dev> <298881.rc1537314723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298881#discussion_r1537798546
X-GitHub-Login: fricklerhandwerk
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

Whatever is most likely to succeed and leave users with something usable. Ideally someone shepherds that transition until it's done, otherwise it's likely to lose track or motivation. @DanielSidhion already has an ongoing project with consolidating API docs formatting. @Aleksanaa would you be interested in keeping an eye out or driving that?
