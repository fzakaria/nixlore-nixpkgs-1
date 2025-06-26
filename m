From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 26 Jun 2025 08:31:04 +0000
Message-ID: <409797.rc2168507556@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2160061579@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2160061579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2168507556
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -252,3 +252,47 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +
> +For example, for glibc 2.40.1 CPE would be `cpe:2.3:a:gnu:glibc:2.40:1::::::`.
> +
> +#### `meta.identifiers.cpeParts` {#var-meta-identifiers-cpeParts}
> +
> +This attribute contains an attribute set of all parts of the CPE for this package. Most of the parts default to an empty string, with some exceptions:
> +
> +* `vendor` cannot be deduced from other sources, so it must be specified by the package author

We could pin down such a policy later, but as a first approximation how about the DNS domain name of upstream?
