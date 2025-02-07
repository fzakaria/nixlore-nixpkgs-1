From: "philippmd" <philippmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_DuckDB_1.1.3_=E2=86=92_1.2.0?=
Date: Fri, 07 Feb 2025 12:42:28 +0000
Message-ID: <380080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380080
X-GitHub-Login: philippmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

duckdb

### Upstream version

1.2.0

### Nixpkgs version

1.1.3

### Changelog

https://github.com/duckdb/duckdb/releases/tag/v1.2.0

### Notify maintainers

I tried to update this myself, but it seems like the hash in `versions.json` is not checked/used so I was a bit uncomfortable doing that...
`nix-shell maintainers/scripts/update.nix --argstr path duckdb` works.

I also changed the version/rev manually:
```
diff --git a/pkgs/development/libraries/duckdb/versions.json b/pkgs/development/libraries/duckdb/versions.json
index 2ed38b48db51..d5874d9011a2 100644
--- a/pkgs/development/libraries/duckdb/versions.json
+++ b/pkgs/development/libraries/duckdb/versions.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.1.3",
-  "rev": "19864453f7d0ed095256d848b46e7b8630989bac",
-  "hash": "sha256-Inaawm6mAy1CPCPfGO5LNBgaF/QcZOTAjm1aGjrJp6w="
+  "version": "1.2.0",
+  "rev": "5f5512b827df6397afd31daedb4bbdee76520019",
+  "hash": ""
 }
--
2.47.0
```

and checked that the resulting `duckdb` binary works (MacOS). However as you can see it worked without setting a correct hash so I am slightly concerned :)

@costrouc @cpcloud

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380080
