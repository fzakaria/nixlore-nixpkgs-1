From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 28 Jul 2025 13:09:37 +0000
Message-ID: <409797.rc2236392050@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2236392050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -252,3 +252,114 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +
> +## Software identifiers {#sec-meta-identifiers}
> +
> +Package's `meta.identifiers` attribute specifies information about software identifiers associated with this package. Software identifiers are used, for example:
> +* to generate Software Bill of Materials (SBOM) that lists all components used to build the software, which can later be used to perform vulnerability or license analysis of the resulting software;
> +* to lookup software in different vulnerability databases or report new vulnerabilities to them.
> +
> +`meta.identifiers` attribute is optional, and good guesses for some parts of it are generated automatically. It is recommended to fill in missing pieces to help tools mentioned above get precise data. For example, we could get automatic notifications about potential vulnerabilities for users in future. All identifiers specified in `meta.identifiers` are expected to be unambiguous and valid.

```suggestion
`meta.identifiers` attribute is optional, but it is recommended to fill in pieces to help tools mentioned above get precise data. For example, we could get automatic notifications about potential vulnerabilities for users in the future. All identifiers specified in `meta.identifiers` are expected to be unambiguous and valid.
```
