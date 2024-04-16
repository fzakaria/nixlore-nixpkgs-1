From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Tue, 16 Apr 2024 14:26:57 +0000
Message-ID: <303365.r2003818442@nixpkgs.nixlore.dev>
In-Reply-To: <303365@nixpkgs.nixlore.dev>
References: <303365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365#pullrequestreview-2003818442
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I don't like the idea that `default.nix` _MUST_ be edited when adding a new extension in its own directory.
Wouldn't it be possible to make something similar to `pkgs/by-name` instead?

Reviewed-by: drupol <drupol@users.noreply.github.com>
