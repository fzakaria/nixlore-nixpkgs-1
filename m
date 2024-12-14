From: "drawnwren" <drawnwren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.fastapi-cli: handle missing optional-dependencies in uvicorn
Date: Sat, 14 Dec 2024 00:48:39 +0000
Message-ID: <365075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365075
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package breaks my python project because optional-dependencies doesn't always exist on uvicorn.

## Things done

I made its dependency on optional-dependency account for them being potentially empty.

- Built on platform(s)
  - [x ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365075
base-commit: 9a5c9fb07412bf180b6c91d12b4bfaa06596f92c
