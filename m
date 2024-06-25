From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Tue, 25 Jun 2024 07:38:10 +0000
Message-ID: <269042.c2188195872@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-2188195872
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-darwin`:
```
muon| Using subprojects/muon/subprojects/tinyjson.wrap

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
Run-time dependency libcurl found: YES 8.7.1
Run-time dependency libarchive found: YES 3.7.4
Run-time dependency uuid found: YES 1.6.2
Run-time dependency libpkgconf found: YES 2.2.0
Run-time dependency fmt found: NO (tried pkgconfig and framework)

meson.build:148:15: ERROR: Dependency "fmt" not found, tried pkgconfig and framework
```
