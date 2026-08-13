From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Thu, 13 Aug 2026 12:07:53 +0000
Message-ID: <419673.r4926823027@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#pullrequestreview-4926823027
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Initial packaging of `spot-automata` in nixpkgs, providing the Spot LTL/ω-automata manipulation library/tools as a new derivation under `pkgs/by-name/`.

**Changes:**
- Added a new `spot-automata` package derivation using `stdenv.mkDerivation`.
- Fetches the upstream release tarball and enables C++20 during configure.
- Introduces basic `meta` attributes (description, homepage, maintainer, license, platforms).

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
