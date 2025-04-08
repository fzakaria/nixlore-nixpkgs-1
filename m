From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-04
Date: Tue, 08 Apr 2025 05:36:51 +0000
Message-ID: <396080.c2785274624@nixpkgs.nixlore.dev>
In-Reply-To: <396080@nixpkgs.nixlore.dev>
References: <396080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396080#issuecomment-2785274624
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Only in /nix/store/linux-source/bindings/swift/TreeSitterOCamllexTests: TreeSitterOCamllexTests.swift
Only in /nix/store/macos-source/bindings/swift/TreeSitterOCamllexTests: TreeSitterOcamllexTests.swift
Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllexTests~nix~case~hack~1
Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllex~nix~case~hack~1
```

Found the issue, unsure how to fix it
https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2611051415

EDIT: oh wait https://github.com/314eter/tree-sitter-ocamllex/issues/10
