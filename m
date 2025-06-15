From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Sun, 15 Jun 2025 14:04:33 +0000
Message-ID: <412768.c2973904629@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2973904629
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412768 --package garble --package rates --package bunster --package solana-cli --package nesting --package opencloud-desktop --package mount-zip --package foodfetch --package harlequin --package yetris --package gitleaks --package ctags-lsp --package tombl --package tooling-language-server --package keep-sorted --package syndicate-server --package shader-slang --package rails-new --package hello --package mdsf --package mission-center --package minio-warp --package gomanagedocker --package ni --package karma-runner --package crictty --package wrkflw --package pytr --package isa-l --package qownnotes --package cbconvert --package gg-jj --package codeium --package conduktor-ctl --package gocatcli --package remod --package luau-lsp --package lips --package opentabletdriver --package schemat --package autobrr --package fastfetch --package jnv --package metal-cli --package kcc --package nvitop --package rockcraft --package neovim-unwrapped --package hashrat --package hexyl`
Commit: `2e03888d9505368b0679d8d8416f5e4a69e9188d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cbconvert

  :white_check_mark: 59 packages built:

- autobrr
- bunster
- codeium
- conduktor-ctl
- crictty
- ctags-lsp
- fastfetch
- fastfetch.man (fastfetch.man.man)
- foodfetch
- garble
- gg-jj
- gitleaks
- gocatcli
- gomanagedocker
- harlequin
- harlequin.dist (harlequin.dist.dist)
- hashrat
- hello
- hexyl
- isa-l
- jnv
- karma-runner
- kcc
- kcc.dist (kcc.dist.dist)
- keep-sorted
- lips
- luau-lsp
- mdsf
- metal-cli
- minio-warp
- mission-center
- mount-zip
- neovim-unwrapped
- neovim-unwrapped.debug (neovim-unwrapped.debug.debug)
- nesting
- ni
- nvitop
- nvitop.dist (nvitop.dist.dist)
- opencloud-desktop
- opentabletdriver
- pytr
- pytr.dist (pytr.dist.dist)
- qownnotes
- rails-new
- rates
- remod
- rockcraft
- rockcraft.dist (rockcraft.dist.dist)
- schemat
- shader-slang
- shader-slang.debug (shader-slang.debug.debug, shader-slang.debug.dev, shader-slang.debug.doc)
- shader-slang.dev (shader-slang.dev.debug, shader-slang.dev.dev, shader-slang.dev.doc)
- shader-slang.doc (shader-slang.doc.debug, shader-slang.doc.dev, shader-slang.doc.doc)
- solana-cli
- syndicate-server
- tombl
- tooling-language-server
- wrkflw
- yetris

---

Error logs: `x86_64-linux`

cbconvert
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a0gph1qalvrfani4q9dmbjl8s2x1vlja-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
# github.com/gen2brain/go-fitz
vendor/github.com/gen2brain/go-fitz/fitz_cgo.go:543:103: cannot use _Ctype_int(len(buf)) (value of int32 type _Ctype_int) as _Ctype_size_t value in variable declaration</pre>
