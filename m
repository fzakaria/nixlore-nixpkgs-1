From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: fix eval for musl
Date: Tue, 03 Dec 2024 18:15:46 +0000
Message-ID: <361265.c2515272697@nixpkgs.nixlore.dev>
In-Reply-To: <361265@nixpkgs.nixlore.dev>
References: <361265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361265#issuecomment-2515272697
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably safer to re-eval, or is that a last resort thing? It should only break `pkgsStatic`/`pkgsMusl`, but that's still pretty popular.
