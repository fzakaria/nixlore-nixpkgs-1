From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] e-search: init at 15.0.1
Date: Fri, 11 Jul 2025 02:52:17 +0000
Message-ID: <424210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## eSearch

### Description

eSearch is an Electron-based desktop application that integrates screenshot capture, offline and online OCR, real-time translation, reverse image search, and advanced screen recording into a single tool. Designed to bring mobile-style smart search and annotation capabilities to desktops, eSearch offers rich features such as selectable region capture with annotation, multi-language OCR support, AI-powered translation with customizable engines, screen overlays, and supercharged recording with cursor tracking.

### Key features:

* Flexible screenshot capture with annotation, scrolling capture, and beautification
* Offline OCR with PaddleOCR supporting multiple languages and scripts
* Real-time translation via AI models
* Screen recording with zoom, cursor highlights, virtual backgrounds, and editing
* Reverse image search
* Screen overlay windows for magnification and annotations
* System tray integration

### Dependencies:

* Electron (for UI)
* ONNX Runtime (for model execution)
* PaddleOCR models

Resolves #420381

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424210
base-commit: 6ab102c75cad17edae2171feac63b8bf8a825a15
