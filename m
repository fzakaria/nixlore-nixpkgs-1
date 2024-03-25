From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add build rust package with meson example
Date: Mon, 25 Mar 2024 15:49:04 +0000
Message-ID: <298881.rc1537820441@nixpkgs.nixlore.dev>
In-Reply-To: <298881.rc1537314723@nixpkgs.nixlore.dev>
References: <298881@nixpkgs.nixlore.dev> <298881.rc1537314723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298881#discussion_r1537820441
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

In that case let's go towards merging this as a strict improvement and leave dealing with `finalAttrs` for later. I don't have capacity for reviews right now though, so I'm fading into the background again. 👋
