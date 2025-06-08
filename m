From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.remote-explorer: init at 0.5.0
Date: Sun, 08 Jun 2025 15:44:54 +0000
Message-ID: <414942.r2908539098@nixpkgs.nixlore.dev>
In-Reply-To: <414942@nixpkgs.nixlore.dev>
References: <414942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414942#pullrequestreview-2908539098
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thanks for the PR.

It could be merged as-is, true. However, it order to improve the automated update mechanism with nix-update works out of the box, the extension needs to live in its own file.

Could you please make that change?

Here's a couple of PRs to get some inspiration:

https://github.com/NixOS/nixpkgs/pull/406449, https://github.com/NixOS/nixpkgs/pull/405090.
