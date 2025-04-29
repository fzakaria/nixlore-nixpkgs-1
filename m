From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libblake3: fix duplicate patch fields
Date: Tue, 29 Apr 2025 17:44:20 +0000
Message-ID: <402869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402869
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes the duplicate `patch` fields which resulted from merging two separate PRs:

- https://github.com/NixOS/nixpkgs/pull/401250
- https://github.com/NixOS/nixpkgs/pull/402739

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402869
base-commit: 4977d9ec169ff249bc710e607387cdfe56a490f8
