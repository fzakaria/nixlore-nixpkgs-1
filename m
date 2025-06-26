From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 26 Jun 2025 08:32:50 +0000
Message-ID: <409797.rc2168511255@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157121762@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157121762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2168511255
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -252,3 +252,47 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +## Software identifiers {#sec-meta-identifiers}
> +
> +Package's `meta.identifiers` attribute specifies information about software identifiers associated with this package. Software identifiers are used, for example:
> +* to generate Software Bill of Materials (SBOM) that lists all components used to build the software, which can later be used to perform vulnerability or license analysis of the resulting software;
> +* to lookup software in different vulnerability databases or report new vulnerabilities to them.
> +
> +`meta.identifiers` contains `v1` attribute which is an attribute set that guarantees backward compatibility of its constituents. Right now it contains copies of all other attributes in `meta.identifiers`.
> +

I'd say: if you want the package to show up in CVE search to notify its users of potential vulnerabilities.
