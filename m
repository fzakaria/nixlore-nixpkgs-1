From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Tue, 08 Jul 2025 15:42:46 +0000
Message-ID: <423507.r2998206771@nixpkgs.nixlore.dev>
In-Reply-To: <423507@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#pullrequestreview-2998206771
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR introduces the `go-car` package at version 2.14.3, adding its Nix expression, build dependencies, and metadata so it can be used in downstream workflows.

- Adds a new `package.nix` for `go-car` v2.14.3
- Configures build inputs (`libpcap`), vendoring, and Go module settings
- Defines metadata (description, homepage, license, maintainer)

Comments suppressed due to low confidence (1)
**pkgs/by-name/go/go-car/package.nix:35**
* The homepage field should point to the project root (https://github.com/ipld/go-car) rather than the `/cmd` subdirectory.
```
    homepage = "https://github.com/ipld/go-car/cmd";
```
