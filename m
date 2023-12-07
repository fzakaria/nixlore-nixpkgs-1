From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.*: Explicitly pass buildPythonPackage format parameter
Date: Thu, 07 Dec 2023 04:04:27 +0000
Message-ID: <272599.patch.a438294b2f51@nixpkgs.nixlore.dev>
In-Reply-To: <272599@nixpkgs.nixlore.dev>
References: <272599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272599/commits/a438294b2f511e8f20bf4bac40b06a7aacc094c0
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long term we should move everything over to `pyproject = true`, but in
the mean time we can work towards deprecating the implicit `format` paremeter.

cc https://github.com/NixOS/nixpkgs/issues/253154
cc @mweinelt @figsoda
---
[nixlore: this commit changes 2269 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/a438294b2f511e8f20bf4bac40b06a7aacc094c0.patch
