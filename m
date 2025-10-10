From: "pombredanne" <pombredanne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 14:59:37 +0000
Message-ID: <421125.rc2420697291@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.81dc446ee362@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.81dc446ee362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2420697291
X-GitHub-Login: pombredanne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -319,3 +319,22 @@ A readonly attribute that concatenates all CPE parts in one string.
> [...]
> +
> +### Package URL {#sec-meta-identifiers-purl}
> +
> +[Package URL](https://github.com/package-url/purl-spec) (pURL) is a specification to reliably identify and locate software packages. Through identification of software packages, additional (non-major) use cases are e.g. software license cross-verification via third party databases or initial vulnerability response management. Package URL's default to the mkDerivation.src, as the original consumed software package is the single point of truth.
> +
> +#### `meta.identifiers.purlParts` {#var-meta-identifiers-purlParts}
> +
> +This attribute contains an attribute set of all parts of the pURL for this package.

```suggestion
This attribute contains an attribute set of all parts of the PURL for this package.
```

The PURL community has spoken and they want to use all uppercase ;)
