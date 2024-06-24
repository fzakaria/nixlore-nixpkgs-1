From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 24 Jun 2024 15:33:24 +0000
Message-ID: <269042.c2186857358@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-2186857358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
Executing subproject muon:tinyjson

tinyjson| Project name: tiny-json
tinyjson| Project version: undefined
tinyjson| C compiler for the host machine: clang (clang 16.0.6 "clang version 16.0.6")
tinyjson| C linker for the host machine: clang ld64 609
tinyjson| Build targets in project: 8
tinyjson| Subproject tinyjson finished.

muon| Dependency tinyjson found: YES undefined (overridden)
muon| Dependency tracy skipped: feature tracy disabled
muon| Build targets in project: 9
muon| Subproject muon finished.

Run-time dependency nlohmann_json found: YES 3.11.3
Run-time dependency libcurl found: YES 8.8.0
Run-time dependency libarchive found: YES 3.7.4
Run-time dependency uuid found: NO (tried pkgconfig and framework)

meson.build:102:11: ERROR: Dependency "uuid" not found, tried pkgconfig and framework
```
