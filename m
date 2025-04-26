From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: 0.1.27->0.2.0
Date: Sat, 26 Apr 2025 08:05:39 +0000
Message-ID: <401943.rc2061219573@nixpkgs.nixlore.dev>
In-Reply-To: <401943.r2795820921@nixpkgs.nixlore.dev>
References: <401943@nixpkgs.nixlore.dev> <401943.r2795820921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401943#discussion_r2061219573
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/hardcode-dependencies.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/hardcode-dependencies.patch

This patch can be replaced (simplified?) by [`substituteInPlace`](https://github.com/NixOS/nixpkgs/blob/6bbad3c5f78cac9bd718cdbf2b1065a17a9a2871/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix#L32-L36).
