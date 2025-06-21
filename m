From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 21 Jun 2025 15:12:48 +0000
Message-ID: <409797.rc2160061862@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2160061862
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -252,3 +252,47 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +* *update* - name of the latest update, can be a patch version for semanticly versioned packages
> +* *edition* - any additional specification about the version
> +
> +For example, for glibc 2.40.1 CPE would be `cpe:2.3:a:gnu:glibc:2.40:1::::::`.
> +
> +#### `meta.identifiers.cpeParts` {#var-meta-identifiers-cpeParts}
> +
> +This attribute contains an attribute set of all parts of the CPE for this package. Most of the parts default to an empty string, with some exceptions:

Does this mean they are supposed to be generated, or they can be left blank? When should people specify them?
