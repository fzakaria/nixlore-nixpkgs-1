From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 01:18:29 +0000
Message-ID: <413095.r2886398738@nixpkgs.nixlore.dev>
In-Reply-To: <413095@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#pullrequestreview-2886398738
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

Adds a new Nix package for the Pure Data “ELSE” externals collection at version 1.0-beta.

- Introduces `pd-else` derivation fetching from GitHub and building via CMake
- Patches CMakeLists to use system FFmpeg and links OpenSSL manually
- Defines custom install (`postInstall`) and ELF fixup (`postFixup`) phases

Comments suppressed due to low confidence (1)
**pkgs/by-name/pd/pd-else/package.nix:30**
* No `checkPhase` or tests are defined; consider adding a test phase or running the project's own tests (if available) to verify the build.
```
buildInputs = [
```
