From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Improve gradle section
Date: Sun, 09 Feb 2025 03:27:06 +0000
Message-ID: <380165.rc1947997994@nixpkgs.nixlore.dev>
In-Reply-To: <380165.rc1947992497@nixpkgs.nixlore.dev>
References: <380165@nixpkgs.nixlore.dev> <380165.rc1947992497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380165#discussion_r1947997994
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -87,30 +88,22 @@ stdenv.mkDerivation (finalAttrs: {
>  })
>  ```
>  
> -This allows you to `override` any arguments of the `pkg` used for
> -the update script (for example, `pkg = pdftk.override { enableSomeFlag =
> -true };`), so this is the preferred way.
> +This allows you to `override` any arguments of the `pkg` used for the update script (for example, `pkg = pdftk.override { enableSomeFlag = true };)`,

Oops
