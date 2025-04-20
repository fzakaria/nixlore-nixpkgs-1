From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sun, 20 Apr 2025 17:05:50 +0000
Message-ID: <400164.rc2051766807@nixpkgs.nixlore.dev>
In-Reply-To: <400164.rc2051762325@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.rc2051762325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051766807
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -20,7 +20,7 @@ The following is an example expression using `buildGoModule`:
>      src = fetchFromGitHub {
>        owner = "knqyf263";
>        repo = "pet";
> -      rev = "v${version}";
> +      tag = "v${version}";

Fixed!
