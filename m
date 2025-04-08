From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-04
Date: Tue, 08 Apr 2025 12:08:50 +0000
Message-ID: <396080.c2786224102@nixpkgs.nixlore.dev>
In-Reply-To: <396080@nixpkgs.nixlore.dev>
References: <396080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396080#issuecomment-2786224102
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Only in /nix/store/linux-source/bindings/swift/TreeSitterOCamllexTests: TreeSitterOCamllexTests.swift
> Only in /nix/store/macos-source/bindings/swift/TreeSitterOCamllexTests: TreeSitterOcamllexTests.swift
> Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllexTests~nix~case~hack~1
> Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllex~nix~case~hack~1
> ```
> 
> Found the issue, unsure how to fix it [#295363 (comment)](https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2611051415)
> 
> EDIT: oh wait [314eter/tree-sitter-ocamllex#10](https://github.com/314eter/tree-sitter-ocamllex/issues/10)

Oh yeah, that makes sense. Thanks for linking that.
