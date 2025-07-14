From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 08:48:40 +0000
Message-ID: <424987.r3015371752@nixpkgs.nixlore.dev>
In-Reply-To: <424987@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#pullrequestreview-3015371752
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`installShellFiles` must be included in `nativeBuildInputs` to avoid build failures. @acid-bong, I’d appreciate your feedback on these changes.

Reviewed-by: delafthi <delafthi@users.noreply.github.com>
