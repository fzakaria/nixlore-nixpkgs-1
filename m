From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Fri, 25 Jul 2025 08:51:37 +0000
Message-ID: <421992.c3116953684@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3116953684
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream just moved the vscode extension build from the default `scripts/build.js` to a standalone script in google-gemini/gemini-cli#4799. This means we won't need the workaround patch for now.
Perhaps we can simply wait for the 0.1.14 release.
Once that's out, we'll also need to update the `GIT_COMMIT_INFO` generation according to the upstream `scripts/generate-git-commit-info.js` changes and remove the `gemini-cli-vscode-ide-companion` dead link in the `installPhase`.
If this PR is closed, I'll open a new one after the 0.1.14 release to address these changes.
