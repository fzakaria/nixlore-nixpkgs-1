From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: milvus-lite
Date: Fri, 25 Oct 2024 07:43:00 +0000
Message-ID: <351103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351103
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/milvus-io/milvus-lite/tree/main/python
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  grpcio-testing,
  pytestCheckHook,
  pythonOlder,
  scikit-learn,
  tqdm,
}:

buildPythonPackage rec {
  pname = "milvus-lite";
  version = "2.4.10";
  pyproject = true;

  disabled = pythonOlder "3.7";

  src = fetchFromGitHub {
    owner = "milvus-io";
    repo = "milvus-lite";
    rev = "refs/tags/v${version}";
    hash = "sha256-HuGTPpGo5j9RCgmsvuXTVhaSfwY/MCm5D2EowMNKjTE=";
  };
```
**Project description**

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351103
