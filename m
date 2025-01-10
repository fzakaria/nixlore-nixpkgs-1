From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 15:46:01 +0000
Message-ID: <287852.rc1910557586@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1910393028@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1910393028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910557586
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,219 @@
> [...]
> +  version = "1";
> +
> +  factor-lang = factorPackages.factor-minimal-gui;
> +
> +  src = fetchFromGitHub {
> +    name = finalAttrs.pname;
> +    owner = "Capital-EX";
> +    repo = finalAttrs.pname;

Good catch! It should.
