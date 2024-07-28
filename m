From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 22:43:58 +0000
Message-ID: <326383.rc1694351573@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694315095@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694351573
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> +# Build Support {#sec-build-support}
> +
> +## `pkgs.substitute` {#pkgs-substitute}
> +
> +`pkgs.substitute` is a wrapper around [the `substitute` function](#fun-substitute) provided by the

This sentence was mostly used to help reference the reader to the additional documentation, in case they (like myself) are relatively new to nix and may not know about alternative approaches to solve the same problem. Shall I remove it?
