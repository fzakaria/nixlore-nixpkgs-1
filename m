From: "olafkfreund" <olafkfreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: php-simplexml-8.1.2
Date: Tue, 30 Jul 2024 16:54:49 +0000
Message-ID: <331126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331126
X-GitHub-Login: olafkfreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *php-simplexml-8.1.2*

### Build log

```
> PASS SimpleXML: invoking key() after the iterator has already been consumed [tests/key_error.phpt]
┃        > SKIP GHSA-3qrf-m4j2-pcrr (libxml global state entity loader bypass) [tests/libxml_global_state_entity_loader_bypass.phpt] reason: zend-test extension not available
┃        > PASS SimpleXML [profile]: Accessing a simple node [tests/profile01.phpt]
┃        > PASS SimpleXML [profile]: Accessing an array of subnodes [tests/profile02.phpt]
┃        > PASS SimpleXML [profile]: Accessing an attribute [tests/profile03.phpt]
┃        > PASS SimpleXML [profile]: Accessing a namespaced element [tests/profile04.phpt]
┃        > PASS SimpleXML [profile]: Accessing an aliased namespaced element [tests/profile05.phpt]
┃        > PASS SimpleXML [profile]: Accessing a namespaced attribute [tests/profile06.phpt]
┃        > PASS SimpleXML [profile]: Accessing an aliased namespaced attribute [tests/profile07.phpt]
┃        > PASS SimpleXML [profile]: Accessing a namespaced attribute without a namespace [tests/profile08.phpt]
┃        > PASS SimpleXML [profile]: Accessing a namespaced element without a namespace [tests/profile09.phpt]
┃        > PASS SimpleXML [profile]: Accessing two attributes with the same name, but different namespaces [tests/profile10.phpt]
┃        > PASS SimpleXML [profile]: Accessing two elements with the same name, but different namespaces [tests/profile11.phpt]
┃        > PASS SimpleXML [profile]: Accessing namespaced root and non namespaced children [tests/profile12.phpt]
┃        > PASS SimpleXML [profile]: Accessing by namespace prefix [tests/profile13.phpt]
┃        > SKIP SimpleXML [interop]: simplexml_import_dom [tests/simplexml_import_dom.phpt] reason: Required extension missing: dom
┃        > PASS simplexml_load_file() [tests/simplexml_load_file.phpt]
┃        > PASS Incorrectly initialized SimpleXmlElement [tests/simplexml_uninitialized.phpt]
┃        > PASS SPL: SimpleXMLIterator [tests/sxe_001.phpt]
┃        > PASS SPL: SimpleXMLIterator and recursion [tests/sxe_002.phpt]
┃        > PASS SPL: SimpleXMLIterator and getChildren() [tests/sxe_003.phpt]
┃        > PASS SPL: SimpleXMLIterator and overridden iterator methods() [tests/sxe_004.phpt]
┃        > PASS SPL: SimpleXMLIterator and overridden count() [tests/sxe_005.phpt]
┃        > =====================================================================
┃        > TIME END 2024-07-30 16:46:43
┃        >
┃        > =====================================================================
┃        > TEST RESULT SUMMARY
┃        > ---------------------------------------------------------------------
┃        > Exts skipped    :    0
┃        > Exts tested     :   12
┃        > ---------------------------------------------------------------------
┃        >
┃        > Number of tests :  131               127
┃        > Tests skipped   :    4 (  3.1%) --------
┃        > Tests warned    :    0 (  0.0%) (  0.0%)
┃        > Tests failed    :    1 (  0.8%) (  0.8%)
┃        > Tests passed    :  126 ( 96.2%) ( 99.2%)
┃        > ---------------------------------------------------------------------
┃        > Time taken      :    1 seconds
┃        > =====================================================================
┃        >
┃        > =====================================================================
┃        > FAILED TEST SUMMARY
┃        > ---------------------------------------------------------------------
┃        > Bug #79971 (special character is breaking the path in xml function) [tests/bug79971_1.phpt]
┃        > =====================================================================
┃        > make: *** [Makefile:136: test] Error 1
┃        For full logs, run 'nix log /nix/store/qhz26ig0n0d43xapgjwp2rj1nllfi133-php-simplexml-8.1.29.drv'.
```

### Additional context

This happen after latest flake update

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331126
