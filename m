From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Wed, 29 Apr 2026 10:42:52 +0000
Message-ID: <347823.r4196162041@nixpkgs.nixlore.dev>
In-Reply-To: <347823@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#pullrequestreview-4196162041
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR improves the NixOS Immich module documentation around binding behavior and extends the Immich NixOS test to exercise the “listen on all interfaces” configuration via `services.immich.host = ""`.

**Changes:**
- Document `services.immich.host = ""` as the way to make Immich listen on all interfaces.
- Add module-source context referencing that this upstream behavior appears undocumented.
- Extend the NixOS Immich test to configure `host = ""` and assert the service is listening beyond loopback.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| nixos/tests/web-apps/immich.nix | Sets `services.immich.host = ""` and adds an assertion intended to verify wildcard listening. |
| nixos/modules/services/web-apps/immich.nix | Updates the `services.immich.host` option docs with an example and guidance for binding to all interfaces. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
