From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: shrink darwin closure
Date: Mon, 30 Dec 2024 15:44:43 +0000
Message-ID: <369399.c2565642725@nixpkgs.nixlore.dev>
In-Reply-To: <369399@nixpkgs.nixlore.dev>
References: <369399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369399#issuecomment-2565642725
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zed-editor's closure currently depends on three versions of apple-sdk, at least two of which are not needed at runtime.

FWIW, no `apple-sdk` package should ever be required at runtime. They contain purely compile‐time stubs. If there’s any remaining it should be possible to remove.

Mild preference to omit (a) in favour of waiting for https://github.com/NixOS/nixpkgs/pull/369094 to make its way through the cycle.
