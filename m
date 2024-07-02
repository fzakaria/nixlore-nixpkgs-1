From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Tue, 02 Jul 2024 05:20:16 +0000
Message-ID: <272380.rc1661847788@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1661582198@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1661582198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1661847788
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,176 @@
> +# Gradle {#gradle}
> +
> +Gradle is a popular build tool for Java/Kotlin. Unfortunately, despite
> +its ubiquity, it has many poor design decisions. Because Gradle itself
> +doesn't offer reproducible builds in any meaningful way, nixpkgs has a
> +man-in-the-middle-proxy designed for intercepting Gradle web requests.

absolutely, that's a much better way to go about it
