From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: improve performance with early cut-off
Date: Fri, 25 Oct 2024 01:57:26 +0000
Message-ID: <350295.rc1815898017@nixpkgs.nixlore.dev>
In-Reply-To: <350295.patch.ea7c2e29be65@nixpkgs.nixlore.dev>
References: <350295@nixpkgs.nixlore.dev> <350295.patch.ea7c2e29be65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350295#discussion_r1815898017
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix

All these https://github.com/NixOS/nixpkgs/blob/062c4f59744fcffa2e5aa3ef443dc8b4d1674ed6/pkgs/top-level/splice.nix#L116-L121
are already in pkgs so they don't have to be added on top again when there's no splicing
