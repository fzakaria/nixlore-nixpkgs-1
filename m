From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Wed, 17 Sep 2025 02:19:54 +0000
Message-ID: <357162.rc2354072093@nixpkgs.nixlore.dev>
In-Reply-To: <357162.patch.c84c439e5ebb@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev> <357162.patch.c84c439e5ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#discussion_r2354072093
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -34,6 +29,19 @@ stdenv.mkDerivation {
> [...]
> +
> +For more information about setup hooks for Java build systems, see
> +the following sections in the manual:
> +* [Gradle](#gradle)
> +* [Maven](#maven)
> +* [Ant](#ant)
> +:::
> +

This is important! Which this had been there before!
