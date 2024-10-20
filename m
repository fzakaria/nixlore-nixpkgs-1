From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.insightface
Date: Sun, 20 Oct 2024 01:57:41 +0000
Message-ID: <349896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349896
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkg 27e30d177e57d912d614c88c622dcfdb2e6e6515

As per InsightFace Python library documentation:

**_For insightface<=0.1.5, we use MXNet as inference backend.
Starting from insightface>=0.2, we use onnxruntime as inference backend._**

onnxruntime is already included and since mxnet is a broken package, once this input is removed, the build is successful.

@oddlama

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349896
