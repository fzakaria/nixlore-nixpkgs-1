From: "JesusSierralaya" <JesusSierralaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: PyWavefront
Date: Fri, 05 Apr 2024 18:10:40 +0000
Message-ID: <301898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301898
X-GitHub-Login: JesusSierralaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> PyWavefront reads Wavefront 3D object files (something.obj, something.obj.gz and something.mtl) and generates interleaved vertex data for each material ready for rendering.


**Metadata**

* homepage URL: https://github.com/pywavefront/PyWavefront
* source URL: https://github.com/pywavefront/PyWavefront
* license: BSD-3-Clause license
* platforms: linux

The version compatible with NixOS 23.11 is 1.3.3. Below is the code for this Python package, which might be useful:

```
  (
    buildPythonPackage rec {
      pname = "PyWavefront";
      version = "1.3.3";
      src = fetchurl {
        url = "https://github.com/pywavefront/PyWavefront/archive/refs/tags/1.3.3.tar.gz";
        sha256 = "sha256-Cf1M0ft46WWe4zuCsbXHFp35f5CNUM0/6/zibGxhkD0=";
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
GitHub: https://github.com/NixOS/nixpkgs/issues/301898
