From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tooling-language-server: rename to deputy, 0.5.0 -> 0.6.0
Date: Sun, 22 Jun 2025 14:24:05 +0000
Message-ID: <418998.c2994244498@nixpkgs.nixlore.dev>
In-Reply-To: <418998@nixpkgs.nixlore.dev>
References: <418998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418998#issuecomment-2994244498
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the [VS Code](https://github.com/filiptibell/deputy/tree/main/editors/vscode) and [Zed](https://github.com/filiptibell/deputy/tree/main/editors/zed) extensions for Deputy now prefer `deputy` from `PATH` by default (and only download a binary if none is found in your PATH), making it easier than before to actually test update PRs
