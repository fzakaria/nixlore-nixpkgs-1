From: "JesusSierralaya" <JesusSierralaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: OCT-Converter
Date: Fri, 05 Apr 2024 18:06:02 +0000
Message-ID: <301897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301897
X-GitHub-Login: JesusSierralaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> In ophthalmology, data acquired from the scanner is often exported in the manufacturer's proprietary file format. OCT-Converter provides python-based tools for extracting images (optical coherence tomography and fundus), as well as associated metadata, from these files.

**Metadata**

* homepage URL: https://github.com/marksgraham/OCT-Converter
* source URL: https://github.com/marksgraham/OCT-Converter
* license: mit
* platforms: linux

The version compatible with NixOS 23.11 is 0.5.7. Below is the code for this Python package, which might be useful:
```
  (
    buildPythonPackage rec {
      pname = "oct_converter";
      version = "0.5.7";
      src = fetchPypi {
        inherit pname version;
        sha256 = "3d6299e0c781f2d520f5475845d6360ac73eb542cd9542645f1bdb628c978424";
      };
      doCheck = false;
      }
  )
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301897
