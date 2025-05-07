From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hm.riscv-venus: init at 1.9.1
Date: Wed, 07 May 2025 16:00:53 +0000
Message-ID: <402782.r2822377318@nixpkgs.nixlore.dev>
In-Reply-To: <402782@nixpkgs.nixlore.dev>
References: <402782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402782#pullrequestreview-2822377318
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please get some inspiration from this PR https://github.com/NixOS/nixpkgs/pull/399845 and split the extension in its own file. It will be easier for the maintenance of the extension.

See the guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md#conventions-for-adding-new-extensions
