From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2
Date: Mon, 21 Apr 2025 00:44:40 +0000
Message-ID: <400426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400426
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates `libblake3` to version `1.8.2`.

This release resolves issues around CMake and pkgconfig and also the MinGW builds.

Related:

- https://github.com/NixOS/nix/issues/12889
- https://github.com/NixOS/nixpkgs/pull/397773
- https://github.com/NixOS/nix/pull/12676

CC @Ericson2314 @Mic92 

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/400426
base-commit: 89df43f46b4e1f9ca227bbe337403876b834bbe7
